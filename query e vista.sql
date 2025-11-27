-- 7.1 Query con operatore di aggregazione e join: Risorse totali impiegate da un autore per una recensione sezionata
SELECT autore as "Nickname autore", sum(num_img) as "Immagini utilizzate", 
	sum(num_aud) as "Audio utilizzati", sum(num_vid) as "Video utilizzati", sum(num_asp) as "Aspect utilizzati"
FROM
	(SELECT recensione.autore as autore, recensione.titolo,count(distinct img.url)AS num_img, 
	      count(distinct aud.url)as num_aud, count(distinct vid.url) as num_vid, count(distinct asp.nome) as num_asp
		FROM recensione 
		left join sezione on (sezione.recensione=recensione.titolo)
		left join immagine_sezione as img on (img.sezione=sezione.titolo and img.recensione=sezione.recensione)
		left join audio_sezione as aud on (aud.sezione=sezione.titolo and aud.recensione=sezione.recensione)
		left join video_sezione as vid on (vid.sezione=sezione.titolo and vid.recensione=sezione.recensione)
		left join aspect as asp on (asp.sezione=sezione.titolo and asp.recensione=sezione.recensione)
		WHERE  recensione.tipo='sezionata'
		GROUP BY recensione.autore, recensione.titolo) as singleReview 
GROUP BY autore;
		
-- 7.2 Query nidificata complessa: Operazione 4
SELECT nome, cognome, COUNT(titolo) AS "Numero recensioni", SUM(preferenze) AS "Preferenze totali",
        COALESCE(SUM((SELECT COUNT(codice)
             FROM commento
             WHERE commento.recensione=recensione.titolo
             GROUP BY recensione)),0) AS "Commenti totali"
FROM recensione JOIN autore ON autore.nickname=recensione.autore    
WHERE recensione."Data" >= current_date - interval '30 days'
GROUP BY recensione.autore,  autore.nome, autore.cognome; 


-- 7.3 Query insiemistica: recensioni di prodotti diversi da laptop con almeno un tag associato
SELECT autore.nome, cognome, titolo
    FROM recensione JOIN autore ON (recensione.autore=autore.nickname)   
EXCEPT
(SELECT autore.nome, cognome, titolo
    FROM recensione JOIN autore ON (recensione.autore=autore.nickname)
    JOIN prodotto ON(recensione.prodotto=prodotto.nome)
    WHERE tipologia='Laptop'
INTERSECT
 SELECT autore.nome, cognome, titolo
    FROM recensione JOIN autore ON (recensione.autore=autore.nickname)
    LEFT JOIN tag_recensione ON (recensione.titolo=tag_recensione.Recensione_Titolo)
 	WHERE tag_recensione.tag_parole_chiave IS null
);


-- 7.4.1 Albero dei commenti di una risposta che si trova al livello più basso.

SELECT recensione, re AS Antenato, answer as Riposta, livello 
	FROM risposta JOIN COMMENTO on answer=codice	
	WHERE answer= ANY(
				select answer 
				FROM risposta 
				WHERE livello=(SELECT MAX(livello) FROM risposta)
			) 
	ORDER BY answer, livello;


-- 8.1 Vista Anteprima recensioni
CREATE VIEW anteprima_recensioni("Nome produttore", "Nome prodotto", "Nickname autore", "Nome autore", "Cognome autore", "Titolo recensione", "Voto recensione", "Preferenze recensione")
AS
SELECT cs.nome, p.nome, a.nickname, a.nome, a.cognome, r.titolo, r.voto, r.preferenze
FROM
	recensione AS r
	INNER JOIN prodotto AS p
		ON r.prodotto=p.nome
	INNER JOIN autore AS a
		ON r.autore=a.nickname
	INNER JOIN Casa_produttrice AS cs
		ON p.Casa_produttrice=cs.nome
ORDER BY
	cs.nome, a.nickname;


-- 8.1.1 Query con Vista: Anteprima recensioni apple con autore affidabile e voto superiore a 5
SELECT ar.*
    FROM anteprima_recensioni AS ar
	INNER JOIN autore AS a ON ar."Nickname autore"=a.nickname
    WHERE ar."Nome produttore" ILIKE 'apple'
	AND	ar."Voto recensione">5
	AND	4 <= (
		SELECT count(titolo)
		FROM recensione
		WHERE autore=ar."Nickname autore"
	);
	

