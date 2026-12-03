DROP TABLE IF EXISTS Provincia CASCADE;
DROP TABLE IF EXISTS Ente_comunale CASCADE;
DROP TABLE IF EXISTS Ente_regionale CASCADE;
DROP TABLE IF EXISTS Ente CASCADE;
DROP TABLE IF EXISTS Quartiere CASCADE;
DROP TABLE IF EXISTS Appartenenza CASCADE;
DROP TABLE IF EXISTS Configurazione_stradale CASCADE;
DROP TABLE IF EXISTS Strada CASCADE;
DROP TABLE IF EXISTS Zona CASCADE;
DROP TABLE IF EXISTS Partecipante CASCADE;
DROP TABLE IF EXISTS Impiegato CASCADE;
DROP TABLE IF EXISTS Campagna CASCADE;
DROP TABLE IF EXISTS Intervento CASCADE;
DROP TABLE IF EXISTS Utilizzo CASCADE;
DROP TABLE IF EXISTS Mezzo CASCADE;
DROP TABLE IF EXISTS Possesso CASCADE;
DROP TABLE IF EXISTS Caratteristica CASCADE;
DROP TABLE IF EXISTS Esecuzione CASCADE;
DROP TABLE IF EXISTS Numero_telefonico CASCADE;
DROP TABLE IF EXISTS Volontario CASCADE;
DROP TABLE IF EXISTS Associazione CASCADE;
DROP TABLE IF EXISTS Zanzara CASCADE;
DROP TABLE IF EXISTS Contraddistinta CASCADE;
DROP TABLE IF EXISTS Distribuzione_geografica CASCADE;
DROP TABLE IF EXISTS Portatrice CASCADE;
DROP TABLE IF EXISTS Malattia CASCADE;
DROP TABLE IF EXISTS Causa CASCADE;
DROP TABLE IF EXISTS Sintomo CASCADE;

DROP DOMAIN IF EXISTS CHECKPARTECIPANTI;
DROP DOMAIN IF EXISTS CHECKCODSTRADA;
DROP DOMAIN IF EXISTS CHECKCODINTERVENTO;
CREATE DOMAIN CHECKPARTECIPANTI AS int CHECK (VALUE >= 0);
CREATE DOMAIN CHECKCODSTRADA AS int CHECK (VALUE > 0);
CREATE DOMAIN CHECKCODINTERVENTO AS int CHECK (VALUE > 0);

CREATE TABLE Provincia (
    sigla char(2) PRIMARY KEY,
    nome varchar(40) NOT NULL
);

CREATE TABLE Ente (
    codice_ente varchar(4) PRIMARY KEY,
    nome varchar(40) NOT NULL
);

CREATE TABLE Ente_comunale (
    ente varchar(4) PRIMARY KEY,
    sindaco varchar(70),
    provincia char(2), 
    FOREIGN KEY(provincia) REFERENCES Provincia(sigla) ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY(ente) REFERENCES Ente(codice_ente) ON UPDATE CASCADE ON DELETE RESTRICT 
);

CREATE TABLE Ente_regionale (
    ente varchar(4) PRIMARY KEY,
    FOREIGN KEY(ente) REFERENCES Ente(codice_ente) ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Quartiere (
    id_quartiere char(4) PRIMARY KEY,
    nome varchar(40) NOT NULL
);

CREATE TABLE Zona(
    codice_zona char(4),
    ente varchar(4),
    nome varchar(40) NOT NULL,
    data_inizio_infestazione date NOT NULL,
    data_fine_infestazione date,
    tipo_zona varchar(14) CHECK (tipo_zona in ('IN_LAVORAZIONE','DISINFESTATA')) NOT NULL,
    PRIMARY KEY(codice_zona, ente),
    FOREIGN KEY(ente) REFERENCES Ente(codice_ente) ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Configurazione_stradale(
    nome varchar(20) PRIMARY KEY
);

CREATE TABLE Strada (
    codice_strada CHECKCODSTRADA PRIMARY KEY,
    configurazione_stradale varchar(15),
    nome_strada varchar(25) NOT NULL,
    infestazione boolean,
    materiale varchar(30) NOT NULL,
    tipologia_strada varchar(30) NOT NULL,
    estremo_iniziale varchar(25) NOT NULL,
    estremo_finale varchar(25) NOT NULL,
    zona char(4),
	ente varchar(4),
    FOREIGN KEY(configurazione_stradale) REFERENCES Configurazione_stradale(nome) ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY(zona,ente) REFERENCES Zona(codice_zona,ente) ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Appartenenza (
    strada CHECKCODSTRADA,
    quartiere char(4),
    PRIMARY KEY(strada, quartiere),
    FOREIGN KEY(strada) REFERENCES Strada(codice_strada) ON UPDATE CASCADE ON DELETE RESTRICT 
    DEFERRABLE INITIALLY DEFERRED,
    FOREIGN KEY(quartiere) REFERENCES Quartiere(id_quartiere) ON UPDATE CASCADE ON DELETE RESTRICT 
    DEFERRABLE INITIALLY DEFERRED
);


CREATE TABLE Partecipante(
    codice_fiscale char(16) PRIMARY KEY,
    nome varchar(50) NOT NULL,
    cognome varchar(50) NOT NULL,
    data_di_nascita date NOT NULL
);


CREATE TABLE Impiegato(
    partecipante char(16) PRIMARY KEY,
    matricola varchar(15) NOT NULL,
    data_assunzione date NOT NULL,
    FOREIGN KEY(partecipante) REFERENCES Partecipante(codice_fiscale) ON DELETE RESTRICT
);


CREATE TABLE Campagna(
    codice_campagna int PRIMARY KEY,
    descrizione text,
    data_inizio date NOT NULL,
    data_fine date,
    stato_campagna varchar(9) check (stato_campagna in ('IN_CORSO','TERMINATA')) NOT NULL,
    impiegato char(16),
    FOREIGN KEY(impiegato) REFERENCES Impiegato(partecipante) ON DELETE RESTRICT
);


CREATE TABLE Intervento(
    codice_intervento CHECKCODINTERVENTO,
    zona char(4),
	ente varchar(4),
    numero_partecipanti CHECKPARTECIPANTI,
    data_inizio date NOT NULL,
    data_fine date,
    stato_intervento varchar(10) check (stato_intervento in ('IN_CORSO','EFFETTUATO')) NOT NULL,
    campagna int,
    PRIMARY KEY(codice_intervento, zona, ente),
    FOREIGN KEY(zona,ente) REFERENCES Zona(codice_zona,ente) ON UPDATE CASCADE ON DELETE RESTRICT
    DEFERRABLE INITIALLY DEFERRED,
    FOREIGN KEY(campagna) REFERENCES Campagna(codice_campagna) ON UPDATE CASCADE ON DELETE RESTRICT
    DEFERRABLE INITIALLY DEFERRED
);

CREATE TABLE Mezzo(
    targa varchar(12) PRIMARY KEY,
    max_passeggeri int NOT NULL
);

CREATE TABLE Utilizzo(
    intervento CHECKCODINTERVENTO,
    mezzo varchar(12),
	zona char(4),
	ente varchar(4),
    PRIMARY KEY(intervento, mezzo),
    FOREIGN KEY(intervento, zona, ente) REFERENCES Intervento(codice_intervento, zona, ente) ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY(mezzo) REFERENCES Mezzo(targa) ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Caratteristica(
    tipologia_caratteristica varchar(50) PRIMARY KEY
);

CREATE TABLE Possesso(
    mezzo varchar(12),
    caratteristica varchar(50),
    PRIMARY KEY(mezzo,caratteristica),
    FOREIGN KEY(mezzo) REFERENCES Mezzo(targa) ON UPDATE CASCADE ON DELETE RESTRICT
    DEFERRABLE INITIALLY DEFERRED,
    FOREIGN KEY(caratteristica) REFERENCES Caratteristica(tipologia_caratteristica) ON UPDATE CASCADE ON DELETE RESTRICT
    DEFERRABLE INITIALLY DEFERRED
);


CREATE TABLE Esecuzione(
    intervento CHECKCODINTERVENTO,
    partecipante char(16),
	zona char(4),
	ente varchar(4),
    PRIMARY KEY(intervento, partecipante),
    FOREIGN KEY(intervento, zona, ente) REFERENCES Intervento(codice_intervento, zona, ente) ON UPDATE CASCADE ON DELETE RESTRICT
    DEFERRABLE INITIALLY DEFERRED,
    FOREIGN KEY(partecipante) REFERENCES Partecipante(codice_fiscale) ON DELETE RESTRICT
    DEFERRABLE INITIALLY DEFERRED
);

CREATE TABLE Numero_telefonico(
    numero varchar(15) PRIMARY KEY,
    partecipante char(16),
    FOREIGN KEY(partecipante) REFERENCES Partecipante(codice_fiscale) ON DELETE RESTRICT
);

CREATE TABLE Volontario(
    partecipante char(16) PRIMARY KEY,
    professione varchar(40),
    FOREIGN KEY(partecipante) REFERENCES Partecipante(codice_fiscale) ON DELETE RESTRICT
);


CREATE TABLE Zanzara(
    id_zanzara int PRIMARY KEY,
    specie varchar(50)
);

CREATE TABLE Associazione(
    campagna int,
    zanzara int,
    PRIMARY KEY(campagna, zanzara),
    FOREIGN KEY(campagna) REFERENCES Campagna(codice_campagna) ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY(zanzara) REFERENCES Zanzara(id_zanzara) ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Distribuzione_geografica(
    nazione varchar(30) PRIMARY KEY
);

CREATE TABLE Contraddistinta(
    zanzara int,
    distribuzione_geografica varchar(30),
    PRIMARY KEY(zanzara, distribuzione_geografica),
    FOREIGN KEY(zanzara) REFERENCES Zanzara(id_zanzara) ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY(distribuzione_geografica) REFERENCES Distribuzione_geografica(nazione) ON DELETE RESTRICT
);

CREATE TABLE Malattia(
    codice_malattia int PRIMARY KEY,
    nome varchar(30) NOT NULL
);

CREATE TABLE Portatrice(
    zanzara int,
    malattia int,
    PRIMARY KEY(zanzara, malattia),
    FOREIGN KEY(zanzara) REFERENCES Zanzara(id_zanzara) ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY(malattia) REFERENCES Malattia(codice_malattia) ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Sintomo(
    nome_sintomo varchar(40) PRIMARY KEY
);

CREATE TABLE Causa(
    malattia int,
    sintomo varchar(40),
    PRIMARY KEY(malattia, sintomo),
    FOREIGN KEY(malattia) REFERENCES Malattia(codice_malattia) ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY(sintomo) REFERENCES Sintomo(nome_sintomo) ON UPDATE CASCADE ON DELETE RESTRICT
);