INSERT INTO Provincia (sigla, nome) 
VALUES 
    ('RM', 'Roma'),
    ('MI', 'Milano'),
    ('NA', 'Napoli'),
    ('TO', 'Torino'),
    ('VE', 'Venezia'),
    ('FI', 'Firenze'),
    ('BO', 'Bologna'),
    ('PA', 'Palermo'),
    ('GE', 'Genova'),
    ('BZ', 'Bolzano'),
    ('TN', 'Trento'),
    ('CA', 'Cagliari'),
    ('CT', 'Catania'),
    ('PG', 'Perugia'),
    ('SI', 'Siena'),
    ('PV', 'Pavia'),
    ('MS', 'Massa'),
    ('LT', 'Latina'),
    ('AP', 'Ascoli Piceno'),
    ('PC', 'Piacenza');


INSERT INTO Ente (codice_ente, nome) 
VALUES 
    ('H501', 'Comune di Roma'),
    ('F205', 'Comune di Milano'),
    ('F839', 'Comune di Napoli'),
    ('L219', 'Comune di Torino'),
    ('L736', 'Comune di Venezia'),
    ('D612', 'Comune di Firenze'),
    ('A944', 'Comune di Bologna'),
    ('G273', 'Comune di Palermo'),
    ('D969', 'Comune di Genova'),
    ('A952', 'Comune di Bolzano'),
    ('L378', 'Comune di Trento'),
    ('B354', 'Comune di Cagliari'),
    ('C351', 'Comune di Catania'),
    ('G478', 'Comune di Perugia'),
    ('I726', 'Comune di Siena'),
    ('G388', 'Comune di Pavia'),
    ('F023', 'Comune di Massa'),
    ('E472', 'Comune di Latina'),
    ('A462', 'Comune di Ascoli Piceno'),
    ('G535', 'Comune di Piacenza'),
    ('1', 'Regione Abruzzo'),
    ('2', 'Regione Basilicata'),
    ('4', 'Regione Calabria'),
    ('5', 'Regione Campania'),
    ('6', 'Regione Emilia Romagna'),
    ('7', 'Regione Friuli Venezia Giulia'),
    ('8', 'Regione Lazio'),
    ('9', 'Regione Liguria'),
    ('10', 'Regione Lombardia'),
    ('11', 'Regione Marche'),
    ('12', 'Regione Molise'),
    ('13', 'Regione Piemonte'),
    ('14', 'Regione Puglia'),
    ('15', 'Regione Sardegna'),
    ('16', 'Regione Sicilia'),
    ('17', 'Regione Toscana'),
    ('18', 'Regione Trentino Alto Adige'),
    ('19', 'Regione Umbria'),
    ('20', 'Regione Valle d´Aosta'),
    ('21', 'Regione Veneto');


INSERT INTO Ente_comunale (ente, sindaco, provincia) 
VALUES 
    ('H501', 'Roberto Gualtieri', 'RM'),
    ('F205', 'Giuseppe Sala', 'MI'),
    ('F839', 'Gaetano Manfredi', 'NA'),
    ('L219', 'Stefano Lo Russo', 'TO'),
    ('L736', 'Luigi Brugnaro', 'VE'),
    ('D612', 'Dario Nardella', 'FI'),
    ('A944', 'Matteo Lepore', 'BO'),
    ('G273', 'Roberto Lagalla', 'PA'),
    ('D969', 'Marco Bucci', 'GE'),
    ('A952', 'Renzo Caramaschi', 'BZ'),
    ('L378', 'Franco Ianeselli', 'TN'),
    ('B354', 'Paolo Truzzu', 'CA'),
    ('C351', 'Enrico Trantino', 'CT'),
    ('G478', 'Andrea Romizi', 'PG'),
    ('I726', 'Nicoletta Fabio', 'SI'),
    ('G388', 'Alessandro Cattaneo', 'PV'),
    ('F023', 'Francesco Persiani', 'MS'),
    ('E472', 'Matilde Celentano', 'LT'),
    ('A462', 'Marco Fioravanti', 'AP'),
    ('G535', 'Katia Tarasconi', 'PC');


INSERT INTO Ente_regionale (ente)
VALUES
    ('1'),
    ('2'),
    ('4'),
    ('5'),
    ('6'),
    ('7'),
    ('8'),
    ('9'),
    ('10'),
    ('11'),
    ('12'),
    ('13'),
    ('14'),
    ('15'),
    ('16'),
    ('17'),
    ('18'),
    ('19'),
    ('20'),
    ('21');


INSERT INTO Configurazione_stradale (nome)
VALUES 
    ('Piazza'),
    ('Piazzetta'),
    ('Piazzale'),
    ('Vicolo'),
    ('Via'),
    ('Viale'),
    ('Corso'),
    ('Contrada'),
    ('Rotatoria');


INSERT INTO Zona (codice_zona, ente, nome, data_inizio_infestazione, data_fine_infestazione, tipo_zona)
VALUES
    ('Z02C', 'H501', 'Zona 2', '2023-05-01', NULL, 'IN_LAVORAZIONE'),
    ('Z007', 'F205', 'Zona 7', '2023-07-10', NULL, 'IN_LAVORAZIONE'),
    ('Z019', 'F839', 'Zona 19', '2023-06-15', '2023-06-24', 'DISINFESTATA'),
    ('Z034', 'L219', 'Zona 34', '2023-08-20', NULL, 'IN_LAVORAZIONE'),
    ('Z003', 'L736', 'Zona 3', '2023-07-01', '2023-07-06', 'DISINFESTATA'),
    ('Z05B', 'D612', 'Zona 5', '2023-08-05', NULL, 'IN_LAVORAZIONE'),
    ('Z007', 'G273', 'Zona 7', '2023-08-15', '2023-08-19', 'DISINFESTATA'),
    ('Z022', 'D969', 'Zona 22', '2023-04-20', NULL, 'IN_LAVORAZIONE'),
    ('Z08D', 'A944', 'Zona 8', '2023-08-25', '2023-09-01', 'DISINFESTATA'),
    ('Z012', 'B354', 'Zona 12', '2023-04-10', NULL, 'IN_LAVORAZIONE'),
    ('Z02C', 'A952', 'Zona 2', '2023-07-20', NULL, 'IN_LAVORAZIONE'),
    ('Z07O', 'L378', 'Zona 7', '2023-06-05', '2023-06-10', 'DISINFESTATA'),
    ('Z045', 'H501', 'Zona 45', '2023-09-10', NULL, 'IN_LAVORAZIONE'),
    ('Z04P', 'F839', 'Zona 4', '2023-07-25', '2023-08-02', 'DISINFESTATA'),
    ('Z032', 'L219', 'Zona 32', '2023-05-15', NULL, 'IN_LAVORAZIONE');


INSERT INTO Appartenenza (strada, quartiere) 
VALUES
    (2153, 'Q001'),
    (8567, 'Q002'),
    (3498, 'Q013'),
    (7642, 'Q017'),
    (2314, 'Q026'),
    (5768, 'Q019'),
    (3546, 'Q010'),
    (8921, 'Q023'),
    (4678, 'Q558'),
    (2346, 'Q344'),
    (6541, 'Q101'),
    (7529, 'Q102'),
    (8952, 'Q205'),
    (9832, 'Q206'),
    (2875, 'Q009'),
    (1265, 'Q011'),
    (3652, 'Q007'),
    (4879, 'Q008'),
    (6982, 'Q602'),
    (5741, 'Q603'),
    (2389, 'Q708');


INSERT INTO Quartiere (id_quartiere, nome) 
VALUES 
    ('Q001', 'Flaminio'),
    ('Q002', 'Parioli'),
    ('Q013', 'Lambrate'),
    ('Q017', 'San Siro'),
    ('Q026', 'Scampia'),
    ('Q019', 'Fuorigrotta'),
    ('Q010', 'Lingotto'),
    ('Q023', 'Mirafiori Sud'),
    ('Q558', 'San Marco'),
    ('Q344', 'Santa Croce'),
    ('Q101', 'Centro Storico'),
    ('Q102', 'Campo di Marte'),
    ('Q205', 'Santo Stefano'),
    ('Q206', 'Savena'),
    ('Q009', 'Libertà'),
    ('Q011', 'Settecannoli'),
    ('Q007', 'Ponente'),
    ('Q008', 'Medio Levante'),
    ('Q602', 'Oltrisalco-Aslago'),
    ('Q603', 'Europa-Novacella'),
    ('Q708', 'Mattarello');
    


INSERT INTO Strada (codice_strada, configurazione_stradale, nome_strada, infestazione, materiale, tipologia_strada, estremo_iniziale, estremo_finale, zona, ente)
VALUES 
    (2153, 'Via', 'Roma', false, 'Asfalto', 'Strada urbana di scorrimento', 'Piazza Garibaldi', 'Piazza San Marco', 'Z02C', 'H501'),
    (8567, 'Viale', 'Italia', false, 'Basolato', 'Strada urbana di scorrimento', 'Piazza della Libertà', 'Piazza Dante', 'Z007', 'F205'),
    (3498, 'Via', 'Milano', true, 'Bianca', 'Strada urbana di quartiere', 'Piazza XX Settembre', 'Piazza del Duomo', 'Z019', 'F839'),
    (7642, 'Viale', 'Dei Giardini', false, 'Di Terra', 'Strada urbana ciclabile', 'Piazza Garibaldi', 'Piazza della Repubblica', 'Z022', 'D969'),
    (2314, 'Corso', 'Venezia', true, 'Pavè', 'Strada urbana di quartiere', 'Piazza Dante', 'Piazza San Marco', 'Z02C', 'A952'),
    (5768, 'Viale', 'Dei Pini', false, 'Sanpietrini', 'Strada urbana ciclabile', 'Piazza della Libertà', 'Piazza XX Settembre', 'Z05B', 'D612'),
    (3546, 'Via', 'Verdi', true, 'Masegni', 'Strada urbana di scorrimento', 'Piazza Garibaldi', 'Piazza San Marco', 'Z007', 'G273'),
    (8921, 'Vicolo', 'Dei Fiori', true, 'Selciato', 'Strada urbana di quartiere', 'Piazza della Repubblica', 'Piazza Dante', 'Z022', 'D969'),
    (4678, 'Piazza', 'Grande', false, 'Macadam', 'Strada urbana di quartiere', 'Piazza XX Settembre', 'Piazza del Duomo', 'Z08D', 'A944'),
    (2346, 'Piazzetta', 'Garibaldi', true, 'Di Tronchi', 'Strada urbana di scorrimento', 'Piazza Garibaldi', 'Piazza della Libertà', 'Z012', 'B354'),
    (6541, 'Rotatoria', 'Delle Mimose', false, 'Asfalto', 'Strada urbana di scorrimento', 'Viale dei Tigli', 'Viale delle Camelie', 'Z07O', 'L378'),
    (7529, 'Contrada', 'Delle Viole', true, 'Selciato', 'Strada urbana di quartiere', 'Via dei Girasoli', 'Via dei Fiori', 'Z04P', 'F839'),
    (8952, 'Piazzale', 'Della Libertà', false, 'Basolato', 'Strada urbana di quartiere', 'Corso Vittorio Emanuele', 'Corso Italia', 'Z045', 'H501'),
    (9832, 'Rotatoria', 'Delle Rose', false, 'Asfalto', 'Strada urbana di scorrimento', 'Via dei Tigli', 'Via delle Camelie', 'Z019', 'F839'),
    (2875, 'Rotatoria', 'Dei Girasoli', true, 'Asfalto', 'Strada urbana di scorrimento', 'Viale dei Pini', 'Viale delle Rose', 'Z02C', 'A952'),
    (1265, 'Via', 'Delle Palme', false, 'Asfalto', 'Strada urbana di quartiere', 'Vicolo dei Gabbiani', 'Piazza del Sole', 'Z07O', 'L378'),
    (3652, 'Viale', 'Vesuvio', true, 'Basolato', 'Strada urbana di scorrimento', 'Largo dei Pini', 'Via del Mare', 'Z007', 'G273'),
    (4879, 'Corso', 'Reale', false, 'Pavè', 'Strada urbana di quartiere', 'Piazza della Fontana', 'Via della Luna', 'Z019', 'F839'),
    (6982, 'Via', 'Dei Cipressi', true, 'Bianca', 'Strada urbana ciclabile', 'Piazza dei Fiori', 'Viale delle Rose', 'Z02C', 'H501'),
    (5741, 'Piazza', 'Della Vittoria', false, 'Sanpietrini', 'Strada urbana di quartiere', 'Piazzetta degli Angeli', 'Corso dei Leoni', 'Z012', 'B354'),
    (2389, 'Via', 'Delle Querce', true, 'Masegni', 'Strada urbana di scorrimento', 'Vicolo delle Fate', 'Viale delle Stelle', 'Z05B', 'D612');



INSERT INTO Esecuzione (intervento, partecipante, zona, ente)
VALUES 
    ('3289', 'RSSMRA90E15A001V', 'Z02C', 'A952'),
    ('6309', 'CNTMRC89M22Y856H', 'Z032', 'L219'),
    ('7532', 'FRRMIC93P18D613K', 'Z007', 'G273'),
    ('8025', 'CSTFNF84M17A953F', 'Z032', 'L219'),
    ('1249', 'RSSGLI87T12L736Q', 'Z022', 'D969');
	


INSERT INTO Partecipante (codice_fiscale, nome, cognome, data_di_nascita)
VALUES 
    ('RSSMRA90E15A001V', 'Mario', 'Rossi', '1990-05-15'),
    ('RSSGLI87T12L736Q', 'Giulia', 'Russo', '1987-12-12'),
    ('CNTMRC89M22Y856H', 'Marco', 'Conti', '1989-06-22'),
    ('FRRMIC93P18D613K', 'Roberto', 'Ferrari', '1993-09-19'),
    ('CSTFNF84M17A953F', 'Simona', 'Costa', '1984-08-18');
    

INSERT INTO Impiegato (partecipante, matricola, data_assunzione)
VALUES 
    ('RSSMRA90E15A001V', 9042180972, '2022-03-15'),
    ('RSSGLI87T12L736Q', 3168071329, '2021-07-20'),
    ('CNTMRC89M22Y856H', 7251034226, '2020-11-10'),
    ('FRRMIC93P18D613K', 8104923146, '2023-01-05'),
    ('CSTFNF84M17A953F', 5980263114, '2022-09-30');


INSERT INTO Intervento (codice_intervento, zona, ente, numero_partecipanti, data_inizio, data_fine, stato_intervento, campagna)
VALUES
    ('3289', 'Z02C', 'A952', 9, '2023-07-22', '2023-07-30', 'EFFETTUATO', '143'),
    ('6309', 'Z032', 'L219', 14, '2023-05-17', NULL, 'IN_CORSO', '032'),
    ('1249', 'Z022', 'D969', 8, '2023-04-30', '2023-05-05', 'EFFETTUATO', '092'),
    ('8025', 'Z032', 'L219', 11, '2023-05-20', NULL, 'IN_CORSO', '104'),
    ('7532', 'Z007', 'G273', 17, '2023-08-20', NULL, 'IN_CORSO', '044');


INSERT INTO Campagna (codice_campagna, descrizione, data_inizio, data_fine, stato_campagna, impiegato)
VALUES 
    ('092', 'Controllo e mitigazione della popolazione di zanzare', '2023-05-01', NULL, 'IN_CORSO', 'RSSMRA90E15A001V'),
    ('044', 'Campagna di disinfestazione zanzare nelle aree urbane', '2023-07-01', NULL, 'IN_CORSO', 'CNTMRC89M22Y856H'),
    ('104', 'Sensibilizzazione alla prevenzione delle punture di zanzara', '2023-08-01', '2023-08-14', 'TERMINATA', 'RSSGLI87T12L736Q'),
    ('143', 'Campagna di trattamento larvicida contro le zanzare', '2023-06-01', '2023-07-31', 'TERMINATA', 'RSSGLI87T12L736Q'),
    ('032', 'Monitoraggio delle popolazioni di zanzare attraverso trappole', '2023-10-01', '2023-10-14', 'TERMINATA', 'CSTFNF84M17A953F');


INSERT INTO Possesso (mezzo, caratteristica)
VALUES
	('S578IL', 'Mezzo pesante'),
	('1-ABC-003', 'Mezzo con capacità di carico'),
	('CZ889KF', 'Mezzo a 4 ruote'),
	('R-945-DX', 'Mezzo con sistema di irrorazione'),
	('SG49125', 'Mezzo con sistema di disinfezione');


INSERT INTO Mezzo (targa, max_passeggeri)
VALUES 
    ('S578IL', 5),
    ('1-ABC-003', 8),
    ('CZ889KF', 4),
    ('R-945-DX', 3),
    ('SG49125', 1);

INSERT INTO Utilizzo (intervento, mezzo, zona, ente)
VALUES 
    ('3289', 'S578IL', 'Z02C', 'A952'),
    ('3289', 'R-945-DX', 'Z02C', 'A952'),
    ('6309', '1-ABC-003', 'Z032', 'L219'),
    ('7532', 'CZ889KF', 'Z007', 'G273'),
    ('8025', 'SG49125', 'Z032', 'L219'),
    ('1249', 'R-945-DX', 'Z022', 'D969');


INSERT INTO Caratteristica (tipologia_caratteristica)
VALUES 
    ('Mezzo a 4 ruote'),
    ('Mezzo pesante'),
    ('Mezzo con capacità di carico'),
    ('Mezzo con sistema di irrorazione'),
    ('Mezzo con sistema di disinfezione');


INSERT INTO Numero_telefonico (numero, partecipante)
VALUES 
    ('3812345678', 'CSTFNF84M17A953F'),
    ('3423456789', 'RSSGLI87T12L736Q'),
    ('3515243786', 'RSSMRA90E15A001V'),
    ('3456789012', 'FRRMIC93P18D613K'),
    ('3657890231', 'CNTMRC89M22Y856H');


INSERT INTO Volontario (partecipante, professione)
VALUES 
    ('CSTFNF84M17A953F', 'Insegnante'),
    ('RSSGLI87T12L736Q', 'Studente'),
    ('FRRMIC93P18D613K', 'Ingegnere'),
    ('RSSMRA90E15A001V', 'Impiegato'),
    ('CNTMRC89M22Y856H', 'Artista');


INSERT INTO Zanzara (id_zanzara, specie)
VALUES 
    ('765', 'Aedes aegypti'),
    ('014', 'Culex pipiens'),
    ('222', NULL),
    ('948', 'Anopheles gambiae'),
    ('100', 'Culiseta longiareolata');
    

INSERT INTO Associazione (campagna, zanzara)
VALUES 
    ('092', '765'),
    ('044', '014'),
    ('104', '948'),
    ('104', '014'),
    ('143', '222'),
    ('032', '100');

INSERT INTO Distribuzione_geografica (nazione)
VALUES 
    ('Italia'),
    ('Francia'),
    ('Germania'),
    ('Spagna'),
    ('Regno Unito'),
    ('Cina'),
    ('Giappone'),
    ('Sudafrica'),
    ('Indonesia'),
    ('Turchia');


INSERT INTO Contraddistinta (zanzara, distribuzione_geografica)
VALUES 
    ('765', 'Italia'),
    ('948', 'Francia'),
    ('765', 'Spagna'),
    ('948', 'Germania'),
    ('014', 'Regno Unito'),
    ('222', 'Cina'),
    ('222', 'Giappone'),
    ('014', 'Sudafrica'),
    ('100', 'Indonesia'),
    ('100', 'Turchia');


INSERT INTO Malattia (codice_malattia, nome)
VALUES 
    ('01', 'Malaria'),
    ('02', 'Dengue'),
    ('03', 'Zika'),
    ('04', 'Chikungunya'),
    ('05', 'Febbre gialla');


INSERT INTO Portatrice (zanzara, malattia)
VALUES 
    ('948', '04'),
    ('014', '02'),
    ('765', '05'),
    ('100', '03'),
    ('222', '01');


INSERT INTO Sintomo (nome_sintomo)
VALUES 
    ('Febbre'),
    ('Mal di testa'),
    ('Nausea'),
    ('Rash cutaneo'),
    ('Dolore articolare'),
    ('Affaticamento'),
    ('Dolori muscolari'),
    ('Congiuntivite'),
    ('Prurito');


INSERT INTO Causa (malattia, sintomo)
VALUES 
    ('03', 'Febbre'),
    ('04', 'Mal di testa'),
    ('01', 'Nausea'),
    ('05', 'Rash cutaneo'),
    ('02', 'Nausea'),
    ('02', 'Dolore articolare'),
    ('03', 'Affaticamento'),
    ('05', 'Congiuntivite'),
    ('04', 'Dolori muscolari'),
    ('01', 'Affaticamento');