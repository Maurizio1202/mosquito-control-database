/*Riepilogo campagne ed interventi, SEZIONE 7.1. del documento*/

SELECT cam.codice_campagna, cam.descrizione, cam.stato_campagna,
SUM(numero_partecipanti) AS tot_part_campagna,
COUNT(inter.codice_intervento) AS num_interventi,
COUNT(DISTINCT zanz.specie) num_specie_interessate
FROM CAMPAGNA AS cam JOIN INTERVENTO AS inter ON cam.codice_campagna = campagna
JOIN ASSOCIAZIONE AS ass ON cam.codice_campagna = ass.campagna
JOIN ZANZARA AS zanz ON ass.zanzara = zanz.id_zanzara
GROUP BY (cam.codice_campagna, cam.descrizione, cam.stato_campagna);





/*Campagna con il minor numero di partecipanti, SEZIONE 7.2. del documento*/

SELECT vnp.codice_campagna, vnp.tot_part_campagna 
FROM  (SELECT cam.codice_campagna, cam.descrizione, cam.stato_campagna, SUM(numero_partecipanti) AS tot_part_campagna
		FROM CAMPAGNA AS cam JOIN INTERVENTO AS inter ON cam.codice_campagna = campagna
			GROUP BY (cam.codice_campagna, cam.descrizione, cam.stato_campagna)) AS vnp 
WHERE vnp.tot_part_campagna = (SELECT MIN(tot_part_campagna) FROM (SELECT cam.codice_campagna, cam.descrizione, cam.stato_campagna, SUM(numero_partecipanti) AS tot_part_campagna
		FROM CAMPAGNA AS cam JOIN INTERVENTO AS inter ON cam.codice_campagna = campagna
			GROUP BY (cam.codice_campagna, cam.descrizione, cam.stato_campagna)));







/*Campagne in corso e terminate nel mese di luglio, SEZIONE 7.3. del documento*/

SELECT cam.codice_campagna, cam.descrizione, cam.stato_campagna, cam.data_inizio, cam.data_fine 
FROM CAMPAGNA as cam WHERE stato_campagna = 'IN_CORSO'

UNION

SELECT cam.codice_campagna, cam.descrizione, cam.stato_campagna, cam.data_inizio, cam.data_fine 
FROM CAMPAGNA cam WHERE stato_campagna = 'TERMINATA'
AND '07' = EXTRACT(MONTH FROM (cam.data_fine));



/*Elenco degli interventi che utilizzano più di un mezzo, SEZIONE 7.4. del documento*/

SELECT inter.codice_intervento, 
COUNT(util.mezzo) AS numero_mezzi_utilizzati
FROM Intervento AS inter
JOIN Utilizzo AS util ON inter.codice_intervento = util.intervento
GROUP BY inter.codice_intervento
HAVING COUNT(util.mezzo) > 1;




/*Elenco delle zanzare che sono state trovate in più di una campagna, SEZIONE 7.5. del documento*/

SELECT zan.id_zanzara,
COUNT(DISTINCT ass.campagna) AS numero_campagne
FROM Zanzara AS zan
JOIN Associazione AS ass ON zan.id_zanzara = ass.zanzara
GROUP BY zan.id_zanzara
HAVING COUNT(DISTINCT ass.campagna) > 1;




/*Vista v_zanzare, SEZIONE 8.1. del documento*/

CREATE OR REPLACE VIEW v_zanzare AS
SELECT DISTINCT ass.campagna, zan.specie, cds.distribuzione_geografica, mal.nome AS PORTATRICE_DI, cs.sintomo
FROM zanzara AS zan JOIN ASSOCIAZIONE AS ass ON zan.id_zanzara = ass.zanzara
JOIN CONTRADDISTINTA AS cds ON zan.id_zanzara = cds.zanzara
JOIN PORTATRICE AS por ON zan.id_zanzara = por.zanzara
JOIN MALATTIA AS mal ON por.malattia = mal.codice_malattia
JOIN CAUSA AS cs ON mal.codice_malattia = cs.malattia
ORDER BY ass.campagna ASC;





/*Vista v_strade, SEZIONE 8.2. del documento*/

CREATE OR REPLACE VIEW v_strade AS
SELECT DISTINCT st.* , inter.codice_intervento, inter.numero_partecipanti, inter.data_inizio, inter.data_fine, inter.stato_intervento, inter.campagna
FROM CAMPAGNA AS cam JOIN INTERVENTO AS inter ON  cam.codice_campagna = inter.campagna
JOIN ZONA AS zon ON inter.zona = zon.codice_zona AND inter.ente = zon.ente
JOIN STRADA AS st ON zon.codice_zona = st.zona AND zon.ente = st.ente;







/*Query con vista: Strade coinvolte nell'infestazione di zanzare, SEZIONE 8.2.1. del documento*/

SELECT DISTINCT vs.codice_strada, vs.configurazione_stradale || ' ' || vs.nome_strada AS nome_completo_strada, vs.infestazione,  vz.portatrice_di AS malattia
FROM v_strade AS vs JOIN v_zanzare AS vz ON vs.campagna = vz.campagna;






/*Vista v_numero_partecipanti, SEZIONE 8.3. del documento*/

CREATE OR REPLACE VIEW v_numero_partecipanti AS
SELECT cam.codice_campagna, cam.descrizione, cam.stato_campagna,
SUM(numero_partecipanti) AS tot_part_campagna
FROM CAMPAGNA AS cam JOIN INTERVENTO AS inter ON cam.codice_campagna = campagna
GROUP BY (cam.codice_campagna, cam.descrizione, cam.stato_campagna);







/*Query con vista: Campagna con il minor numero di partecipanti, SEZIONE 8.3.1. del documento*/

SELECT vnp.codice_campagna, vnp.tot_part_campagna
FROM v_numero_partecipanti AS vnp
WHERE vnp.tot_part_campagna = (SELECT MIN(tot_part_campagna) FROM v_numero_partecipanti);