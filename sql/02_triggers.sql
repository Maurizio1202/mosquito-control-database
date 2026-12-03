/*Trigger inizializzazione, SEZIONE 9.1. del documento*/

CREATE OR REPLACE FUNCTION upd_num_partecipanti()
RETURNS TRIGGER
LANGUAGE PLPGSQL
AS
$$
DECLARE
n_part integer;

BEGIN

SELECT numero_partecipanti INTO n_part
FROM intervento
WHERE codice_intervento = NEW.intervento;

UPDATE INTERVENTO SET numero_partecipanti = n_part+1
WHERE codice_intervento = NEW.intervento;

RETURN NEW;
END;
$$;


CREATE OR REPLACE TRIGGER tr_numero_partecipanti
AFTER INSERT ON ESECUZIONE
FOR EACH ROW
EXECUTE PROCEDURE upd_num_partecipanti();





/*Trigger inizializzazione: tr_formato_cf, SEZIONE 9.1.2. del documento*/


CREATE OR REPLACE FUNCTION formato_cf()
RETURNS TRIGGER 
LANGUAGE PLPGSQL
AS $$
BEGIN

    IF LENGTH(NEW.codice_fiscale) <> 16 THEN
        RAISE EXCEPTION 'Il codice fiscale non è della corretta lunghezza: %', NEW.codice_fiscale;
    END IF;
	
    IF NEW.codice_fiscale !~ '^[A-Z]{6}[0-9]{2}[A-Z][0-9]{2}[A-Z][0-9]{3}[A-Z]$' OR
       SUBSTRING(NEW.codice_fiscale FROM 1 FOR 6) !~ '^[A-Z]{6}$' OR
       SUBSTRING(NEW.codice_fiscale FROM 7 FOR 2) !~ '^[0-9]{2}$' OR
       SUBSTRING(NEW.codice_fiscale FROM 9 FOR 1) !~ '^[A-Z]$' OR
       SUBSTRING(NEW.codice_fiscale FROM 10 FOR 2) !~ '^[0-9]{2}$' OR
       SUBSTRING(NEW.codice_fiscale FROM 12 FOR 1) !~ '^[A-Z]$' OR
       SUBSTRING(NEW.codice_fiscale FROM 13 FOR 3) !~ '^[0-9]{3}$' OR
       SUBSTRING(NEW.codice_fiscale FROM 16 FOR 1) !~ '^[A-Z]$' THEN
        RAISE EXCEPTION 'Il formato del codice fiscale non è valido: %', NEW.codice_fiscale;
    END IF;

    RETURN NEW;
END;
$$;



CREATE TRIGGER tr_formato_cf
AFTER INSERT OR UPDATE ON PARTECIPANTE
FOR EACH ROW
EXECUTE PROCEDURE formato_cf();






/*Trigger vincoli aziendali: aggiornamento tipo_zona, SEZIONE 9.2.1. del documento*/

CREATE OR REPLACE FUNCTION upd_tipo_zona()
RETURNS TRIGGER
LANGUAGE PLPGSQL
AS
$$

BEGIN
IF TG_ARGV[0] = 'ZONA' THEN
IF NEW.data_fine_infestazione IS NOT NULL THEN
UPDATE zona SET tipo_zona = 'DISINFESTATA'
WHERE codice_zona = new.codice_zona
AND ente = new.ente;
ELSE
UPDATE zona SET tipo_zona = 'IN_LAVORAZIONE'
WHERE codice_zona = new.codice_zona
AND ente = new.ente;
END IF;
END IF;

RETURN NEW;
END;
$$;



CREATE OR REPLACE TRIGGER tr_tipo_zona 
AFTER UPDATE OF data_fine_infestazione ON ZONA 
FOR EACH ROW
WHEN (OLD.data_fine_infestazione IS DISTINCT FROM NEW.data_fine_infestazione)
EXECUTE PROCEDURE upd_tipo_zona('ZONA');







/*Trigger vincoli aziendali: aggiornamento stato_intervento, SEZIONE 9.2.2. del documento*/

CREATE OR REPLACE FUNCTION upd_stato_intervento()
RETURNS TRIGGER
LANGUAGE PLPGSQL
AS
$$

BEGIN
IF TG_ARGV[0] = 'INTERVENTO' THEN
IF NEW.data_fine IS NOT NULL THEN
UPDATE intervento SET stato_intervento = 'EFFETTUATO'
WHERE zona = new.zona
AND ente = new.ente
AND codice_intervento = new.codice_intervento;
ELSE
UPDATE intervento SET stato_intervento = 'IN_CORSO'
WHERE zona = new.zona
AND ente = new.ente
AND codice_intervento = new.codice_intervento;
END IF;
END IF;

RETURN NEW;
END;
$$;


CREATE OR REPLACE TRIGGER tr_stato_intervento 
AFTER UPDATE OF data_fine ON INTERVENTO 
FOR EACH ROW
WHEN (OLD.data_fine IS DISTINCT FROM NEW.data_fine)
EXECUTE PROCEDURE upd_stato_intervento('INTERVENTO');









/*Trigger vincoli aziendali: aggiornamento stato_campagna, SEZIONE 9.2.3. del documento*/

CREATE OR REPLACE FUNCTION upd_stato_campagna()
RETURNS TRIGGER
LANGUAGE PLPGSQL
AS
$$

BEGIN
IF TG_ARGV[0]='CAMPAGNA' THEN
IF NEW.data_fine IS NOT NULL THEN
UPDATE campagna SET stato_campagna = 'TERMINATA'
WHERE codice_campagna = new.codice_campagna;
ELSE
UPDATE campagna SET stato_campagna = 'IN_CORSO'
WHERE codice_campagna = new.codice_campagna;
END IF;
END IF;

RETURN NEW;
END;
$$;



CREATE OR REPLACE TRIGGER tr_stato_campagna 
AFTER UPDATE OF data_fine ON CAMPAGNA 
FOR EACH ROW
WHEN (OLD.data_fine IS DISTINCT FROM NEW.data_fine)
EXECUTE PROCEDURE upd_stato_campagna('CAMPAGNA');









/*Trigger vincoli aziendali: data inizio infestazione zona, SEZIONE 9.2.4. del documento*/


CREATE OR REPLACE FUNCTION dii_più_recente_di_dfi() 
RETURNS TRIGGER 
LANGUAGE PLPGSQL
AS 
$$

BEGIN
    IF NEW.data_inizio_infestazione > NEW.data_fine_infestazione THEN
        RAISE EXCEPTION 'La data di inizio infestazione di una zona non può essere più recente della data di fine infestazione (% > %)',
                        NEW.data_inizio_infestazione, NEW.data_fine_infestazione;
    END IF;

    RETURN NEW;
END;
$$;



CREATE TRIGGER tr_dii_più_recente_di_dfi
AFTER INSERT OR UPDATE ON ZONA
FOR EACH ROW
EXECUTE PROCEDURE dii_più_recente_di_dfi();









/*Trigger vincoli aziendali: data inizio intervento, SEZIONE 9.2.5. del documento*/


CREATE OR REPLACE FUNCTION di_più_recente_di_df() 
RETURNS TRIGGER 
LANGUAGE PLPGSQL
AS 
$$
BEGIN
    IF NEW.data_inizio > NEW.data_fine THEN
        RAISE EXCEPTION 'La data di inizio di un intervento non può essere più recente della data di fine (% > %)',
                        NEW.data_inizio, NEW.data_fine;
    END IF;
    RETURN NEW;
END;
$$;


CREATE TRIGGER tr_di_più_recente_di_df
AFTER INSERT OR UPDATE ON INTERVENTO
FOR EACH ROW
EXECUTE PROCEDURE di_più_recente_di_df();







/*Trigger vincoli aziendali: data inizio campagna, SEZIONE 9.2.6. del documento*/


CREATE OR REPLACE FUNCTION di_più_recente_di_df_campagna() 
RETURNS TRIGGER 
LANGUAGE PLPGSQL
AS 
$$
BEGIN
    IF NEW.data_inizio > NEW.data_fine THEN
        RAISE EXCEPTION 'La data di inizio di una campagna non può essere più recente della data di fine (% > %)',
                        NEW.data_inizio, NEW.data_fine;
    END IF;
    RETURN NEW;
END;
$$;


CREATE TRIGGER tr_di_più_recente_di_df_campagna
AFTER INSERT OR UPDATE ON CAMPAGNA
FOR EACH ROW
EXECUTE PROCEDURE di_più_recente_di_df_campagna();







/*Trigger cardinalità minima: Appartenenza tra Strada e Quartiere*/
CREATE OR REPLACE FUNCTION cardinalita_min_appartenenza() 
RETURNS TRIGGER 
LANGUAGE PLPGSQL
AS 
$$
BEGIN
IF (EXISTS (SELECT id_quartiere FROM Quartiere
WHERE id_quartiere NOT IN (SELECT Quartiere FROM Appartenenza))) THEN
RAISE EXCEPTION 'Quartiere non presente';
END IF;

IF (EXISTS (SELECT codice_strada FROM Strada
WHERE codice_strada NOT IN (SELECT Strada FROM Appartenenza))) THEN
RAISE EXCEPTION 'Strada non presente';
END IF;
RETURN NEW;
END; 
$$; 

CREATE TRIGGER cardinalita_min_appartenenza
AFTER INSERT ON Quartiere
FOR EACH ROW
EXECUTE PROCEDURE cardinalita_min_appartenenza();

CREATE TRIGGER cardinalita_min_appartenenza
AFTER INSERT ON Strada
FOR EACH ROW 
EXECUTE PROCEDURE cardinalita_min_appartenenza();

CREATE TRIGGER cardinalita_min_appartenenza
AFTER DELETE ON Appartenenza
FOR EACH ROW 
EXECUTE PROCEDURE cardinalita_min_appartenenza();





/*Trigger cardinalità minima: Esecuzione tra Intervento e Partecipante*/
CREATE OR REPLACE FUNCTION cardinalita_min_esecuzione() 
RETURNS TRIGGER 
LANGUAGE PLPGSQL
AS 
$$
BEGIN
IF (EXISTS (SELECT codice_intervento FROM Intervento
WHERE codice_intervento NOT IN (SELECT Intervento FROM Esecuzione))) THEN
RAISE EXCEPTION 'Intervento non presente';
END IF;

IF (EXISTS (SELECT codice_fiscale FROM Partecipante
WHERE codice_fiscale NOT IN (SELECT Partecipante FROM Esecuzione))) THEN
RAISE EXCEPTION 'Partecipante non presente';
END IF;
RETURN NEW;
END; 
$$; 

CREATE TRIGGER cardinalita_min_esecuzione
AFTER INSERT ON Intervento
FOR EACH ROW
EXECUTE PROCEDURE cardinalita_min_esecuzione();

CREATE TRIGGER cardinalita_min_esecuzione
AFTER INSERT ON Partecipante
FOR EACH ROW 
EXECUTE PROCEDURE cardinalita_min_esecuzione();

CREATE TRIGGER cardinalita_min_esecuzione
AFTER DELETE ON Esecuzione
FOR EACH ROW 
EXECUTE PROCEDURE cardinalita_min_esecuzione();





/*Trigger cardinalità minima: Possesso tra Caratteristica e Mezzo*/
CREATE OR REPLACE FUNCTION cardinalita_min_possesso() 
RETURNS TRIGGER 
LANGUAGE PLPGSQL
AS 
$$
BEGIN
IF (EXISTS (SELECT tipologia_caratteristica FROM Caratteristica
WHERE tipologia_caratteristica NOT IN (SELECT Caratteristica FROM Possesso))) THEN
RAISE EXCEPTION 'Caratteristica non presente';
END IF;

IF (EXISTS (SELECT targa FROM Mezzo
WHERE targa NOT IN (SELECT Mezzo FROM Possesso))) THEN
RAISE EXCEPTION 'Mezzo non presente';
END IF;
RETURN NEW;
END; 
$$; 

CREATE TRIGGER cardinalita_min_possesso
AFTER INSERT ON Caratteristica
FOR EACH ROW
EXECUTE PROCEDURE cardinalita_min_possesso();

CREATE TRIGGER cardinalita_min_possesso
AFTER INSERT ON Mezzo
FOR EACH ROW 
EXECUTE PROCEDURE cardinalita_min_possesso();

CREATE TRIGGER cardinalita_min_possesso
AFTER DELETE ON Possesso
FOR EACH ROW 
EXECUTE PROCEDURE cardinalita_min_possesso();




/*Trigger cardinalità minima: Costituito tra Intervento e Campagna*/
CREATE OR REPLACE FUNCTION cardinalita_min_costituito() 
RETURNS TRIGGER 
LANGUAGE PLPGSQL
AS 
$$
BEGIN
IF (EXISTS (SELECT codice_campagna FROM Campagna
WHERE codice_campagna NOT IN (SELECT Campagna FROM Intervento))) THEN
RAISE EXCEPTION 'Campagna non presente';
END IF;

RETURN NEW;
END; 
$$;

CREATE TRIGGER cardinalita_min_costituito
AFTER INSERT ON Campagna
FOR EACH ROW
EXECUTE PROCEDURE cardinalita_min_costituito();

CREATE TRIGGER cardinalita_min_costituito
AFTER INSERT ON Intervento
FOR EACH ROW 
EXECUTE PROCEDURE cardinalita_min_costituito();