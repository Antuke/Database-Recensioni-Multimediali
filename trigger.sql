-- 9.1 Trigger inizializzazione: controllo della cardinalità minima tra autore e recensione
CREATE OR REPLACE FUNCTION check_cardinalita_autore()
RETURNS TRIGGER AS $$
BEGIN
	
	if(exists(SELECT nickname from autore
			  WHERE nickname not in (SELECT autore from recensione
						GROUP BY autore 
						HAVING count(*) >= 3))) then
	RAISE EXCEPTION 'l''autore deve avere associate almeno 3 recensioni';
	END IF;
	RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER check_insert_autore
AFTER INSERT ON autore
FOR EACH ROW
EXECUTE PROCEDURE check_cardinalita_autore();

CREATE TRIGGER check_delete_recensione
AFTER DELETE ON recensione
FOR EACH ROW
EXECUTE PROCEDURE check_cardinalita_autore();


-- 9.2.1 Trigger1: Controllo presenza delle valutazioni nelle sezioni
CREATE FUNCTION controllo_valutazione_sezioni()
RETURNS TRIGGER
AS $BODY$
	DECLARE
		tot_items int:=(
			SELECT count(*)
			FROM new_table
		);
		tot_items_without_rate int:=(
			SELECT count(*)
			FROM new_table
			WHERE valutazione IS NULL
		);
		tot_items_with_rate int:= tot_items - tot_items_without_rate;
	BEGIN
		IF (tot_items<>tot_items_with_rate AND tot_items<>tot_items_without_rate) THEN
			RAISE EXCEPTION 'O tutte le sezione o nessuna di esse deve avere la valutazione';
		END IF;
		
		RETURN NULL;
	END;
$BODY$
LANGUAGE plpgsql;

CREATE TRIGGER validazione_valutazione_sezioni
AFTER INSERT ON sezione
REFERENCING NEW TABLE AS new_table
FOR EACH STATEMENT
EXECUTE FUNCTION controllo_valutazione_sezioni();


-- 9.2.2 Trigger2: Settaggio della posizione delle sezioni nella recensione
CREATE FUNCTION settaggio_posizione_sezione()
RETURNS TRIGGER
AS $BODY$
	DECLARE
		ultima_posizione_occupata int:=(
			SELECT max(posizione)
			FROM sezione
			WHERE recensione=NEW.recensione
		);
	BEGIN
		IF (ultima_posizione_occupata IS NULL) THEN
			ultima_posizione_occupata= 0;
		END IF;
		NEW.posizione= ultima_posizione_occupata+1;
		
		RETURN NEW;
	END;
$BODY$
LANGUAGE plpgsql;

CREATE TRIGGER valutazione_posizione_sezione
BEFORE INSERT ON sezione
FOR EACH ROW
EXECUTE FUNCTION settaggio_posizione_sezione();


-- 9.2.3 Trigger3: Settaggio della profondità dei commenti [EXTRA]
CREATE FUNCTION set_profondita()
RETURNS TRIGGER
AS $BODY$
	DECLARE
		code integer;
	BEGIN
		IF NEW.livello =  0 THEN
			RETURN NULL;
		END IF;
		
		SELECT re INTO code
		FROM risposta
		WHERE answer= NEW.re AND livello <> 0;	
		IF code IS NOT NULL THEN
			INSERT INTO risposta VALUES(code, NEW.answer, NEW.livello+1);
		END IF;
		
		RETURN NEW;
	END;
$BODY$
LANGUAGE plpgsql;

CREATE TRIGGER albero_risposta 
AFTER INSERT ON risposta
FOR EACH ROW 
EXECUTE PROCEDURE set_profondita();
