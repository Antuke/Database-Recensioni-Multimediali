 /* Inseriamo i vincoli di integrità referenziale dopo aver creato tutte le tabelle, così possiamo creare le tabelle senza seguire un ordine particolare.*/

drop domain if exists Punteggio cascade;
drop domain if exists url cascade;

create domain Punteggio as numeric(3,1) check(value<=10 and value>=0);
create domain url as varchar(250) ;

-- iniziamo da 17 perché i codici da 1 a 16 l'inserisco manualmente con lo script di popolamento
-- faccio così per comodità coi vincoli di integrità referenziale.

drop sequence if exists codici_commento cascade;
create sequence codici_commento
	INCREMENT 1
	START 17;
	


CREATE TABLE IF NOT EXISTS Recensione
(
    Titolo varchar(250) NOT NULL PRIMARY KEY,
    Voto Punteggio,
    "Data" date NOT NULL,
    Orario time without time zone NOT NULL,
    Giudizio_Finale varchar(5000) NOT NULL,
    Preferenze integer NOT NULL default 0 check (Preferenze >= 0),
    Tipo char(10) NOT NULL check(tipo = 'sezionata' or tipo='libera'),
    Testo varchar(5000),
    Introduzione varchar(5000),
    Prodotto varchar(50) NOT NULL,
    Autore varchar(50) NOT NULL,
    Immagine_copertina url NOT NULL
);

CREATE TABLE IF NOT EXISTS Pro
(
    Frase varchar(500) NOT NULL,
    Recensione varchar(250) NOT NULL,
	PRIMARY KEY(Frase,Recensione)
);

CREATE TABLE IF NOT EXISTS Contro
(
    Frase varchar(500) NOT NULL,
    Recensione varchar(250) NOT NULL,
    PRIMARY KEY(Frase,Recensione)
);

CREATE TABLE IF NOT EXISTS "Link"
(
    URL url NOT NULL check (URL LIKE '%amazon.com%'),
    Recensione varchar(250) NOT NULL,
	PRIMARY KEY(URL,Recensione)
);

CREATE TABLE IF NOT EXISTS Sezione
(
    Titolo varchar(250) NOT NULL,
    Posizione integer NOT NULL check (Posizione>0),
    Testo varchar(5000),
    Valutazione Punteggio,
    Recensione varchar(250) NOT NULL,
    PRIMARY KEY (Titolo, Recensione),
    UNIQUE(Recensione,Posizione)
);

CREATE TABLE IF NOT EXISTS Prodotto
(
    Data_Commercializzazione date NOT NULL,
    Nome varchar(50) NOT NULL PRIMARY KEY,
    Tipologia varchar(50) NOT NULL,
    Casa_produttrice varchar(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS Casa_produttrice
(
    Nome varchar(100) NOT NULL PRIMARY KEY
);

CREATE TABLE IF NOT EXISTS Tag
(
    Parole_Chiave varchar(100) NOT NULL PRIMARY KEY,
    Descrizione varchar(200) NOT NULL
);

-- tabella per gestire N a N
CREATE TABLE IF NOT EXISTS Tag_Recensione
(
    Tag_Parole_Chiave varchar(100) NOT NULL,
    Recensione_Titolo varchar(100) NOT NULL,
	PRIMARY KEY (Tag_Parole_Chiave,Recensione_Titolo)
);

CREATE TABLE IF NOT EXISTS Utente
(
    Nickname varchar(50) NOT NULL PRIMARY KEY,
    Email varchar(255) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS Autore
(
    Nome varchar(50) NOT NULL,
    Cognome varchar(50) NOT NULL,
    Biografia varchar(2500),
    Nickname varchar(50) NOT NULL PRIMARY KEY,
    Città varchar(50) NOT NULL,
    Via varchar(50) NOT NULL,
    Civico integer NOT NULL check (Civico>0),
    Immagine_di_Profilo url
);

CREATE TABLE IF NOT EXISTS Contatto
(
    URL url PRIMARY KEY,
    autore varchar(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS Commento
(
    Mi_piace integer NOT NULL check(Mi_Piace>=0),
    Non_mi_piace integer NOT NULL check(Non_mi_piace>=0),
    codice integer NOT NULL DEFAULT nextval('codici_commento') PRIMARY KEY,
    Data_pubblicazione date NOT NULL,
    Orario time without time zone NOT NULL,
    Recensione varchar(100) NOT NULL,
    Utente varchar(50),
    Testo varchar(500) NOT NULL
);

CREATE TABLE IF NOT EXISTS Risposta
(
    RE integer NOT NULL,
    Answer integer NOT NULL,
    Livello integer NOT NULL,
    PRIMARY KEY (RE, Answer)
);

CREATE TABLE IF NOT EXISTS Immagine_recensione_libera
(
    URL url NOT NULL PRIMARY KEY,
    Descrizione varchar(200) NOT NULL,
    Posizione integer NOT NULL check (Posizione>0),
    Recensione varchar(100) NOT NULL,
    UNIQUE(Recensione,Posizione)
);

CREATE TABLE IF NOT EXISTS Immagine_Sezione
(
    URL url NOT NULL PRIMARY KEY,
    Descrizione varchar(200) NOT NULL,
    Posizione integer NOT NULL check (Posizione>0),
    Sezione varchar(100) NOT NULL,
    Recensione varchar(100) NOT NULL,
    UNIQUE(Recensione,Sezione,Posizione)
);

CREATE TABLE IF NOT EXISTS Audio_Sezione
(
    URL url NOT NULL PRIMARY KEY,
    Sezione varchar(100) NOT NULL,
    Recensione varchar(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS Video_Sezione
(
    URL url NOT NULL PRIMARY KEY,
    Sezione varchar(100) NOT NULL,
    Recensione varchar(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS Audio
(
    URL url NOT NULL PRIMARY KEY,
    Recensione varchar(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS Video
(
    URL url NOT NULL PRIMARY KEY,
    Recensione varchar(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS Aspect
(
    Nome varchar(100) NOT NULL,
    Sezione varchar(100) NOT NULL,
    Recensione varchar(100) NOT NULL,
    PRIMARY KEY (Nome, Sezione, Recensione)
);

	
-- Aggiunta vincoli di integrità referenziali
	
-- non permettiamo l'eliminazione di un prodotto a cui sono collegate recensioni 

ALTER TABLE IF EXISTS Recensione
    ADD FOREIGN KEY (Prodotto)
    REFERENCES Prodotto (Nome)
    ON UPDATE CASCADE
    ON DELETE NO ACTION;


ALTER TABLE IF EXISTS Recensione
    ADD FOREIGN KEY (Autore)
    REFERENCES Autore (Nickname) 
    ON UPDATE CASCADE
    ON DELETE NO ACTION
    DEFERRABLE INITIALLY DEFERRED;

-- Le entità nate da attributi multivalore vengono eliminate all'eliminazione della entità da cui provengono
	
ALTER TABLE IF EXISTS Pro
    ADD FOREIGN KEY (Recensione)
    REFERENCES Recensione (Titolo) 
    ON UPDATE CASCADE
    ON DELETE CASCADE;


ALTER TABLE IF EXISTS Contro
    ADD FOREIGN KEY (Recensione)
    REFERENCES Recensione (Titolo) 
    ON UPDATE CASCADE
    ON DELETE CASCADE;


ALTER TABLE IF EXISTS "Link"
    ADD FOREIGN KEY (Recensione)
    REFERENCES Recensione (Titolo)
    ON UPDATE CASCADE
    ON DELETE CASCADE;


-- Le sezioni di una recensione vengono eliminate all'eliminazione della recensione a cui si riferiscono
	
ALTER TABLE IF EXISTS Sezione
    ADD FOREIGN KEY (Recensione)
    REFERENCES Recensione (Titolo)
    ON UPDATE CASCADE
    ON DELETE CASCADE;


ALTER TABLE IF EXISTS Prodotto
    ADD FOREIGN KEY (Casa_produttrice)
    REFERENCES Casa_produttrice(Nome)
    ON UPDATE NO ACTION
    ON DELETE NO ACTION;


ALTER TABLE IF EXISTS Tag_Recensione
    ADD FOREIGN KEY (Tag_Parole_Chiave)
    REFERENCES  Tag (Parole_Chiave) 
    ON UPDATE CASCADE
    ON DELETE CASCADE;


ALTER TABLE IF EXISTS Tag_Recensione
    ADD FOREIGN KEY (Recensione_TItolo)
    REFERENCES Recensione (Titolo)
    ON UPDATE CASCADE
    ON DELETE CASCADE;


ALTER TABLE IF EXISTS Autore
    ADD FOREIGN KEY (Nickname)
    REFERENCES Utente (Nickname) 
    ON UPDATE CASCADE
    ON DELETE CASCADE;


-- Se l'autore del commento viene eliminato dal DB manteniamo i loro commenti impostando il valore dell'autore a NULL
	
ALTER TABLE IF EXISTS Commento
    ADD FOREIGN KEY (Utente)
    REFERENCES Utente (Nickname) 
    ON UPDATE CASCADE
    ON DELETE SET NULL;


ALTER TABLE IF EXISTS Commento
    ADD FOREIGN KEY (Recensione)
    REFERENCES Recensione (Titolo)
    ON UPDATE CASCADE
    ON DELETE CASCADE;


ALTER TABLE IF EXISTS Risposta
    ADD FOREIGN KEY (RE)
    REFERENCES Commento (codice) 
    ON UPDATE CASCADE
    ON DELETE CASCADE;


ALTER TABLE IF EXISTS Risposta
    ADD FOREIGN KEY (Answer)
    REFERENCES Commento (codice)
    ON UPDATE CASCADE
    ON DELETE CASCADE;


ALTER TABLE IF EXISTS Immagine_recensione_libera
    ADD FOREIGN KEY (Recensione)
    REFERENCES Recensione(Titolo)
    ON UPDATE CASCADE
    ON DELETE CASCADE;


ALTER TABLE IF EXISTS Immagine_Sezione
    ADD FOREIGN KEY (Sezione, Recensione)
    REFERENCES Sezione (Titolo, Recensione ) 
    ON UPDATE CASCADE
    ON DELETE CASCADE;


ALTER TABLE IF EXISTS Audio_Sezione
    ADD FOREIGN KEY (Sezione, Recensione)
    REFERENCES Sezione (Titolo, Recensione ) 
    ON UPDATE CASCADE
    ON DELETE CASCADE;


ALTER TABLE IF EXISTS Video_Sezione
    ADD FOREIGN KEY (Sezione, Recensione)
    REFERENCES Sezione (Titolo, Recensione ) 
    ON UPDATE CASCADE
    ON DELETE CASCADE;

ALTER TABLE IF EXISTS Contatto
    ADD FOREIGN KEY (Autore)
    REFERENCES Autore (Nickname) 
    ON UPDATE CASCADE
    ON DELETE CASCADE;


ALTER TABLE IF EXISTS Audio
    ADD FOREIGN KEY (Recensione)
    REFERENCES Recensione (Titolo) 
    ON UPDATE CASCADE
    ON DELETE CASCADE;


ALTER TABLE IF EXISTS Video
    ADD FOREIGN KEY (Recensione)
    REFERENCES Recensione (Titolo) 
    ON UPDATE CASCADE
    ON DELETE CASCADE;


ALTER TABLE IF EXISTS Aspect
    ADD FOREIGN KEY (Sezione, Recensione)
    REFERENCES Sezione (Titolo, Recensione) 
    ON UPDATE CASCADE
    ON DELETE CASCADE;
