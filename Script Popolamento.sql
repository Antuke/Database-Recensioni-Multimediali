-- Per il corretto popolamento del database sono necessari i trigger

INSERT INTO Utente (Nickname, Email)
VALUES ('Nik0', 'nik0@example.com'),
       ('Vezio', 'vezio@example.com'),
       ('ciso', 'ciso@example.com'),
       ('Lorexae', 'lorexae@example.com');

INSERT INTO Casa_produttrice (Nome)
VALUES ('MSI'),
       ('Microsoft'),
       ('Apple'),
       ('Samsung'),
       ('Sony'),
       ('Canon'),
       ('Nike'),
       ('LG'),
       ('Lenovo'),
       ('Razer'),
       ('Alfa'),
       ('Xiaomi');
	   

INSERT INTO Prodotto (Data_Commercializzazione, Nome, Tipologia, Casa_produttrice)
VALUES ('2023-01-01', 'Kiyo Pro Ultra', 'Webcam', 'Razer'),
       ('2023-02-01', 'Surface Laptop 5', 'Laptop', 'Microsoft'),
       ('2023-03-01', 'iPhone 13', 'Smartphone', 'Apple'),
       ('2023-04-01', 'Galaxy S22', 'Smartphone', 'Samsung'),
       ('2023-05-01', 'PlayStation 5 Pro', 'Console', 'Sony'),
       ('2023-06-01', 'EOS R5', 'Fotocamera', 'Canon'),
       ('2023-07-01', 'Air Max 2023', 'Scarpe', 'Nike'),
       ('2023-08-01', 'UltraBoost 5.0', 'Scarpe', 'Nike'),
       ('2023-09-01', 'OLED TV', 'TV', 'LG'),
       ('2023-10-01', 'ThinkPad X1 Carbon', 'Laptop', 'Lenovo'),
       ('2023-10-01', 'Sinapsi', 'Contatore', 'Alfa'),
       ('2023-01-01','1Control Solo','Apritore Garage','Alfa'),
       ('2023-01-01','Vacuum S12','Aspirapolvere','Xiaomi');


INSERT INTO prodotto (data_commercializzazione, nome, tipologia, Casa_produttrice)
VALUES ('2022-01-01', 'iPhone 12', 'Smartphone', 'Apple');


INSERT INTO prodotto (data_commercializzazione, nome, tipologia, Casa_produttrice)
VALUES ('2021-11-01', 'MacBook Pro', 'Laptop', 'Apple');

INSERT INTO prodotto (data_commercializzazione, nome, tipologia, Casa_produttrice)
VALUES ('2022-03-01', 'Galaxy S23', 'Smartphone', 'Samsung');


INSERT INTO prodotto (data_commercializzazione, nome, tipologia, Casa_produttrice)
VALUES ('2022-02-01', 'Galaxy Tab S8', 'Tablet', 'Samsung');



BEGIN;	   


INSERT INTO Recensione (Titolo, Voto, "Data", Orario, Giudizio_Finale, Preferenze, Tipo, Testo, Prodotto, Autore, Immagine_copertina)
VALUES ('Recensione iPhone 13 di Lorexae', 8.5, '2023-06-07', '09:30:00', 'Una recensione dettagliata dell''iPhone 13 con valutazioni positive.', 10, 'libera', 'L''iPhone 13 è un dispositivo eccellente con prestazioni superiori e una fotocamera di alta qualità. Consiglio vivamente questo prodotto!', 'iPhone 13', 'Lorexae', 'https://example.com/immagine1.jpg');

INSERT INTO Recensione (Titolo, Voto, "Data", Orario, Giudizio_Finale, Preferenze, Tipo, Testo, Prodotto, Autore, Immagine_copertina)
VALUES ('Recensione MacBook Pro di ciso', 4.8, '2023-06-06', '14:45:00', 'Una recensione dettagliata del MacBook Pro con valutazioni positive.', 15, 'libera', 'Il MacBook Pro è un laptop potente e versatile con un design elegante e una durata della batteria eccezionale. È perfetto per professionisti e creativi.', 'MacBook Pro', 'ciso', 'https://example.com/immagine2.jpg');

INSERT INTO Recensione (Titolo, Voto, "Data", Orario, Giudizio_Finale, Preferenze, Tipo, Testo, Prodotto, Autore, Immagine_copertina)
VALUES ('Recensione Galaxy S22 di Lorexae', 9.3, '2023-06-05', '11:15:00', 'Una recensione dettagliata del Galaxy S22 con valutazioni positive.', 8, 'libera', 'Il Galaxy S22 è uno smartphone potente con una fotocamera di alta qualità e un display vivido. È un ottimo dispositivo per gli amanti della tecnologia.', 'Galaxy S22', 'Lorexae', 'https://example.com/immagine3.jpg');

INSERT INTO Recensione (Titolo, Voto, "Data", Orario, Giudizio_Finale, Preferenze, Tipo, Testo, Prodotto, Autore, Immagine_copertina)
VALUES ('Recensione Galaxy Tab S8 di ciso', 8.6, '2023-06-04', '16:20:00', 'Una recensione dettagliata del Galaxy Tab S8 con valutazioni positive.', 12, 'libera', 'Il Galaxy Tab S8 è un tablet performante con un display di alta qualità e funzionalità avanzate. È ideale per l''intrattenimento e la produttività.', 'Galaxy Tab S8', 'ciso', 'https://example.com/immagine4.jpg');
	   

INSERT INTO Recensione (Titolo, Voto, "Data", Orario, Giudizio_Finale, Preferenze, Tipo, Introduzione, Prodotto, Autore, Immagine_copertina)
VALUES ('Recensione Kiyo Pro Ultra di Nik0', 6.5, '2023-06-06', '10:30:00', 'Una recensione completa del Kiyo Pro Ultra',10, 'sezionata', 'Scopriamo insieme le novità del Kiyo!', 'Kiyo Pro Ultra', 'Nik0', 'http://www.example.com/immagine_copertina_kiyo_pro_ultra.jpg'),
       ('Recensione Surface Laptop 5 di Vezio', 7.2, '2023-06-06', '11:00:00', 'Un''ottima esperienza con il Surface Laptop 5',20, 'sezionata', 'Scopriamo insieme le novità del Laptop SUrface!', 'Surface Laptop 5', 'Vezio', 'http://www.example.com/immagine_copertina_surface_laptop_5.jpg'),
       ('Recensione Sinapsi di ciso', 7.7, '2023-06-06', '12:30:00', 'Scopri tutte le funzionalità della Sinapsi',10, 'sezionata', 'Scopriamo insieme le novità del Sinapsi!', 'Sinapsi', 'ciso', 'http://www.example.com/immagine_copertina_sinapsi.jpg'),
       ('Recensione 1Control Solo di Lorexae', 9.3, '2023-06-06', '13:00:00', 'Un''ottima soluzione con il 1Control Solo',20, 'sezionata', 'Scopriamo insieme le novità del 1Control Solo!', '1Control Solo', 'Lorexae', 'http://www.example.com/immagine_copertina_1control_solo.jpg'),
       ('Recensione Vacuum S12 di Nik0', 8.1, '2023-06-06', '14:30:00', 'Il Vacuum S12 è un ottimo aspirapolvere',10, 'sezionata', 'Scopriamo insieme le novità del Vacuum!', 'Vacuum S12', 'Nik0', 'http://www.example.com/immagine_copertina_vacuum_s12.jpg'),
       ('Recensione iPhone 13 di Vezio', 8.8, '2023-06-06', '15:00:00', 'Il nuovo iPhone 13 non delude le aspettative',20, 'sezionata', 'Scopriamo insieme le novità del Iphone 13!', 'iPhone 13', 'Vezio', 'http://www.example.com/immagine_copertina_iphone_13.jpg'),
       ('Recensione Galaxy S22 di ciso', 7.6, '2023-06-06', '16:30:00', 'Uno dei migliori smartphone sul mercato',30, 'sezionata', 'Scopriamo insieme le novità del Galaxy S22!', 'Galaxy S22', 'ciso', 'http://www.example.com/immagine_copertina_galaxy_s22.jpg'),
       ('Recensione PlayStation 5 Pro di Lorexae', 9.4, '2023-06-06', '17:00:00', 'La nuova console offre prestazioni straordinarie',20, 'sezionata', 'Scopriamo insieme le novità del PS5!', 'PlayStation 5 Pro', 'Lorexae', 'http://www.example.com/immagine_copertina_playstation_5_pro.jpg'),
       ('Recensione EOS R5 di Nik0', 8.9, '2023-06-06', '18:30:00', 'Una fotocamera professionale di altissima qualità',10, 'sezionata', 'Scopriamo insieme le novità del E0SR5!', 'EOS R5', 'Nik0', 'http://www.example.com/immagine_copertina_eos_r5.jpg'),
       ('Recensione Air Max 2023 di Vezio', 7.3, '2023-06-06', '19:00:00', 'Le nuove Air Max 2023 sono confortevoli e alla moda',20, 'sezionata', 'Scopriamo insieme le novità del Air Max 2023!', 'Air Max 2023', 'Vezio', 'http://www.example.com/immagine_copertina_air_max_2023.jpg');	  
	   

INSERT INTO Autore (Nome, Cognome, Biografia, Nickname, Città, Via, Civico, Immagine_di_Profilo)
VALUES ('Nik', 'Zero', 'Esperto di tecnologia e appassionato di videogiochi', 'Nik0', 'Milano', 'Via Roma', 10, 'http://www.example.com/immagine_profilo_nik0.jpg'),
       ('Vezio', 'Verdi', 'Scrittore freelance specializzato in recensioni di prodotti', 'Vezio', 'Roma', 'Via Milano', 20, 'http://www.example.com/immagine_profilo_vezio.jpg'),
       ('Ciso', 'Rossi', 'Ingegnere informatico con passione per la divulgazione tecnologica', 'ciso', 'Napoli', 'Via Venezia', 30, 'http://www.example.com/immagine_profilo_ciso.jpg'),
       ('Lorena', 'Lorexae', 'Appassionata di videogiochi e tecnologia', 'Lorexae', 'Firenze', 'Via Firenze', 40, 'http://www.example.com/immagine_profilo_lorexae.jpg');


COMMIT;

-- Inserimento delle sezioni per la recensione del Kiyo Pro Ultra di Nik0
INSERT INTO Sezione (Titolo, Testo, Valutazione, Recensione)
VALUES ('Risoluzione',  'Il Kiyo Pro Ultra offre una risoluzione eccezionale.', 4.5, 'Recensione Kiyo Pro Ultra di Nik0'),
       ('Frequenza di aggiornamento', 'La frequenza di aggiornamento del Kiyo Pro Ultra è molto elevata.', 4.2, 'Recensione Kiyo Pro Ultra di Nik0'),
       ('Connettività', 'Il Kiyo Pro Ultra supporta diverse opzioni di connettività.', 4.7, 'Recensione Kiyo Pro Ultra di Nik0');

-- Inserimento delle sezioni per la recensione del Surface Laptop 5 di Vezio
INSERT INTO Sezione (Titolo, Testo, Valutazione, Recensione)
VALUES ('Design',  'Il Surface Laptop 5 ha un design elegante e moderno.', 4.5, 'Recensione Surface Laptop 5 di Vezio'),
       ('Prestazioni',  'Le prestazioni del Surface Laptop 5 sono notevoli.', 4.2, 'Recensione Surface Laptop 5 di Vezio'),
       ('Durata della batteria',  'La durata della batteria del Surface Laptop 5 è eccezionale.', 4.7, 'Recensione Surface Laptop 5 di Vezio');

-- Inserimento delle sezioni per la recensione della Sinapsi di ciso
INSERT INTO Sezione (Titolo, Posizione, Testo, Valutazione, Recensione)
VALUES ('Facilità d''uso', 1, 'La Sinapsi è molto facile da utilizzare.', 4.5, 'Recensione Sinapsi di ciso'),
       ('Funzionalità', 2, 'La Sinapsi offre molte funzionalità avanzate.', 4.2, 'Recensione Sinapsi di ciso'),
       ('Compatibilità', 3, 'La Sinapsi è compatibile con numerosi dispositivi.', 4.7, 'Recensione Sinapsi di ciso');

-- Inserimento delle sezioni per la recensione del 1Control Solo di Lorexae
INSERT INTO Sezione (Titolo, Posizione, Testo, Valutazione, Recensione)
VALUES ('Design', 1, 'Il 1Control Solo ha un design compatto e moderno.', 4.5, 'Recensione 1Control Solo di Lorexae'),
       ('Funzionalità', 2, 'Il 1Control Solo offre molte funzionalità interessanti.', 4.2, 'Recensione 1Control Solo di Lorexae'),
       ('Usabilità', 3, 'L\''1Control Solo è molto facile da utilizzare.', 4.7, 'Recensione 1Control Solo di Lorexae');

-- Inserimento delle sezioni per la recensione del Vacuum S12 di Nik0
INSERT INTO Sezione (Titolo, Posizione, Testo, Valutazione, Recensione)
VALUES ('Potenza di aspirazione', 1, 'Il Vacuum S12 ha una potenza di aspirazione molto elevata.', 4.5, 'Recensione Vacuum S12 di Nik0'),
       ('Accessori inclusi', 2, 'Il Vacuum S12 è fornito di numerosi accessori utili.', 4.2, 'Recensione Vacuum S12 di Nik0'),
       ('Autonomia della batteria', 3, 'L''autonomia della batteria del Vacuum S12 è notevole.', 4.7, 'Recensione Vacuum S12 di Nik0'),
	   ('Design', 4,'Il Design è parecchio notevole', 4.7, 'Recensione Vacuum S12 di Nik0');

-- Inserimento delle sezioni per la recensione dell'iPhone 13 di Vezio
INSERT INTO Sezione (Titolo, Posizione, Testo, Valutazione, Recensione)
VALUES ('Schermo', 1, 'L''iPhone 13 ha un schermo di alta qualità.', 4.5, 'Recensione iPhone 13 di Vezio'),
       ('Fotocamera', 2, 'La fotocamera dell''iPhone 13 offre prestazioni straordinarie.', 4.2, 'Recensione iPhone 13 di Vezio'),
       ('Prestazioni', 3, 'L''iPhone 13 garantisce prestazioni fluide e veloci.', 4.7, 'Recensione iPhone 13 di Vezio');

-- Inserimento delle sezioni per la recensione del Galaxy S22 di ciso
INSERT INTO Sezione (Titolo, Posizione, Testo, Valutazione, Recensione)
VALUES ('Display', 1, 'Il display del Galaxy S22 è luminoso e ricco di colori.', 4.5, 'Recensione Galaxy S22 di ciso'),
       ('Fotocamera', 2, 'La fotocamera del Galaxy S22 cattura immagini di alta qualità.', 4.2, 'Recensione Galaxy S22 di ciso'),
       ('Batteria', 3, 'La batteria del Galaxy S22 ha una buona durata.', 4.7, 'Recensione Galaxy S22 di ciso');

-- Inserimento delle sezioni per la recensione della PlayStation 5 Pro di Lorexae
INSERT INTO Sezione (Titolo, Posizione, Testo, Valutazione, Recensione)
VALUES ('Grafica', 1, 'La grafica della PlayStation 5 Pro è sorprendente.', 4.5, 'Recensione PlayStation 5 Pro di Lorexae'),
       ('Prestazioni', 2, 'Le prestazioni della PlayStation 5 Pro sono eccellenti.', 4.2, 'Recensione PlayStation 5 Pro di Lorexae'),
       ('Esperienza di gioco', 3, 'L\''esperienza di gioco sulla PlayStation 5 Pro è immersiva.', 4.7, 'Recensione PlayStation 5 Pro di Lorexae');

-- Inserimento delle sezioni per la recensione dell'EOS R5 di Nik0
INSERT INTO Sezione (Titolo, Posizione, Testo, Valutazione, Recensione)
VALUES ('Qualità delle immagini', 1, 'L''EOS R5 offre una qualità delle immagini eccezionale.', 4.5, 'Recensione EOS R5 di Nik0'),
       ('Velocità di scatto', 2, 'L''EOS R5 ha una velocità di scatto impressionante.', 4.2, 'Recensione EOS R5 di Nik0'),
       ('Connessioni', 3, 'L''EOS R5 supporta diverse opzioni di connessione.', 4.7, 'Recensione EOS R5 di Nik0');

-- Inserimento delle sezioni per la recensione delle Air Max 2023 di Vezio
INSERT INTO Sezione (Titolo, Posizione, Testo, Valutazione, Recensione)
VALUES ('Comfort', 1, 'Le Air Max 2023 offrono un comfort eccezionale.', 4.5, 'Recensione Air Max 2023 di Vezio'),
       ('Stile', 2, 'Lo stile delle Air Max 2023 è molto apprezzato.', 4.2, 'Recensione Air Max 2023 di Vezio'),
       ('Durata', 3, 'Le Air Max 2023 sono realizzate con materiali di alta qualità.', 4.7, 'Recensione Air Max 2023 di Vezio');




-- Inserimento delle immagini per la sezione "Risoluzione" della recensione del Kiyo Pro Ultra di Nik0
INSERT INTO immagine_sezione (URL, descrizione, posizione, sezione, recensione)
VALUES ('URL_immagine1', 'Immagine della risoluzione del Kiyo Pro Ultra', 1, 'Risoluzione', 'Recensione Kiyo Pro Ultra di Nik0'),
       ('URL_immagine2', 'Immagine dettagliata della risoluzione del Kiyo Pro Ultra', 2, 'Risoluzione', 'Recensione Kiyo Pro Ultra di Nik0');

-- Inserimento delle immagini per la sezione "Frequenza di aggiornamento" della recensione del Kiyo Pro Ultra di Nik0
INSERT INTO immagine_sezione (URL, descrizione, posizione, sezione, recensione)
VALUES ('URL_immagine3', 'Immagine della frequenza di aggiornamento del Kiyo Pro Ultra', 1, 'Frequenza di aggiornamento', 'Recensione Kiyo Pro Ultra di Nik0'),
       ('URL_immagine4', 'Immagine dettagliata della frequenza di aggiornamento del Kiyo Pro Ultra', 2, 'Frequenza di aggiornamento', 'Recensione Kiyo Pro Ultra di Nik0');

-- Inserimento delle immagini per la sezione "Connettività" della recensione del Kiyo Pro Ultra di Nik0
INSERT INTO immagine_sezione (URL, descrizione, posizione, sezione, recensione)
VALUES ('URL_immagine5', 'Immagine delle opzioni di connettività del Kiyo Pro Ultra', 1, 'Connettività', 'Recensione Kiyo Pro Ultra di Nik0'),
       ('URL_immagine6', 'Immagine dettagliata delle opzioni di connettività del Kiyo Pro Ultra', 2, 'Connettività', 'Recensione Kiyo Pro Ultra di Nik0');

-- Inserimento delle immagini per la sezione "Design" della recensione del Surface Laptop 5 di Vezio
INSERT INTO immagine_sezione (URL, descrizione, posizione, sezione, recensione)
VALUES ('URL_immagine7', 'Immagine del design del Surface Laptop 5', 1, 'Design', 'Recensione Surface Laptop 5 di Vezio'),
       ('URL_immagine8', 'Immagine dettagliata del design del Surface Laptop 5', 2, 'Design', 'Recensione Surface Laptop 5 di Vezio');

-- Inserimento delle immagini per la sezione "Prestazioni" della recensione del Surface Laptop 5 di Vezio
INSERT INTO immagine_sezione (URL, descrizione, posizione, sezione, recensione)
VALUES ('URL_immagine9', 'Immagine delle prestazioni del Surface Laptop 5', 1, 'Prestazioni', 'Recensione Surface Laptop 5 di Vezio'),
       ('URL_immagine10', 'Immagine dettagliata delle prestazioni del Surface Laptop 5', 2, 'Prestazioni', 'Recensione Surface Laptop 5 di Vezio');

-- Inserimento delle immagini per la sezione "Durata della batteria" della recensione del Surface Laptop 5 di Vezio
INSERT INTO immagine_sezione (URL, descrizione, posizione, sezione, recensione)
VALUES ('URL_immagine11', 'Immagine della durata della batteria del Surface Laptop 5', 1, 'Durata della batteria', 'Recensione Surface Laptop 5 di Vezio'),
       ('URL_immagine12', 'Immagine dettagliata della durata della batteria del Surface Laptop 5', 2, 'Durata della batteria', 'Recensione Surface Laptop 5 di Vezio');
-- Inserimento delle immagini per la sezione "Facilità d'uso" della recensione della Sinapsi di ciso
INSERT INTO immagine_sezione (URL, descrizione, posizione, sezione, recensione)
VALUES ('URL_immagine13', 'Immagine della facilità d''uso della Sinapsi', 1, 'Facilità d''uso', 'Recensione Sinapsi di ciso'),
       ('URL_immagine14', 'Immagine dettagliata della facilità d''uso della Sinapsi', 2, 'Facilità d''uso', 'Recensione Sinapsi di ciso');

-- Inserimento delle immagini per la sezione "Funzionalità" della recensione della Sinapsi di ciso
INSERT INTO immagine_sezione (URL, descrizione, posizione, sezione, recensione)
VALUES ('URL_immagine15', 'Immagine delle funzionalità avanzate della Sinapsi', 1, 'Funzionalità', 'Recensione Sinapsi di ciso'),
       ('URL_immagine16', 'Immagine dettagliata delle funzionalità avanzate della Sinapsi', 2, 'Funzionalità', 'Recensione Sinapsi di ciso');

-- Inserimento delle immagini per la sezione "Compatibilità" della recensione della Sinapsi di ciso
INSERT INTO immagine_sezione (URL, descrizione, posizione, sezione, recensione)
VALUES ('URL_immagine17', 'Immagine della compatibilità della Sinapsi', 1, 'Compatibilità', 'Recensione Sinapsi di ciso'),
       ('URL_immagine18', 'Immagine dettagliata della compatibilità della Sinapsi', 2, 'Compatibilità', 'Recensione Sinapsi di ciso');

-- Inserimento delle immagini per la sezione "Design" della recensione del 1Control Solo di Lorexae
INSERT INTO immagine_sezione (URL, descrizione, posizione, sezione, recensione)
VALUES ('URL_immagine19', 'Immagine del design del 1Control Solo', 1, 'Design', 'Recensione 1Control Solo di Lorexae'),
       ('URL_immagine20', 'Immagine dettagliata del design del 1Control Solo', 2, 'Design', 'Recensione 1Control Solo di Lorexae');

-- Inserimento delle immagini per la sezione "Funzionalità" della recensione del 1Control Solo di Lorexae
INSERT INTO immagine_sezione (URL, descrizione, posizione, sezione, recensione)
VALUES ('URL_immagine21', 'Immagine delle funzionalità interessanti del 1Control Solo', 1, 'Funzionalità', 'Recensione 1Control Solo di Lorexae'),
       ('URL_immagine22', 'Immagine dettagliata delle funzionalità interessanti del 1Control Solo', 2, 'Funzionalità', 'Recensione 1Control Solo di Lorexae');

-- Inserimento delle immagini per la sezione "Usabilità" della recensione del 1Control Solo di Lorexae
INSERT INTO immagine_sezione (URL, descrizione, posizione, sezione, recensione)
VALUES ('URL_immagine23', 'Immagine dell\''usabilità del 1Control Solo', 1, 'Usabilità', 'Recensione 1Control Solo di Lorexae'),
       ('URL_immagine24', 'Immagine dettagliata dell\''usabilità del 1Control Solo', 2, 'Usabilità', 'Recensione 1Control Solo di Lorexae');

-- Inserimento delle immagini per la sezione "Potenza di aspirazione" della recensione del Vacuum S12 di Nik0
INSERT INTO immagine_sezione (URL, descrizione, posizione, sezione, recensione)
VALUES ('URL_immagine25', 'Immagine della potenza di aspirazione del Vacuum S12', 1, 'Potenza di aspirazione', 'Recensione Vacuum S12 di Nik0'),
       ('URL_immagine26', 'Immagine dettagliata della potenza di aspirazione del Vacuum S12', 2, 'Potenza di aspirazione', 'Recensione Vacuum S12 di Nik0');

-- Inserimento delle immagini per la sezione "Accessori inclusi" della recensione del Vacuum S12 di Nik0
INSERT INTO immagine_sezione (URL, descrizione, posizione, sezione, recensione)
VALUES ('URL_immagine27', 'Immagine degli accessori inclusi con il Vacuum S12', 1, 'Accessori inclusi', 'Recensione Vacuum S12 di Nik0'),
       ('URL_immagine28', 'Immagine dettagliata degli accessori inclusi con il Vacuum S12', 2, 'Accessori inclusi', 'Recensione Vacuum S12 di Nik0');

-- Inserimento delle immagini per la sezione "Autonomia della batteria" della recensione del Vacuum S12 di Nik0
INSERT INTO immagine_sezione (URL, descrizione, posizione, sezione, recensione)
VALUES ('URL_immagine29', 'Immagine dell\''autonomia della batteria del Vacuum S12', 1, 'Autonomia della batteria', 'Recensione Vacuum S12 di Nik0'),
       ('URL_immagine30', 'Immagine dettagliata dell''autonomia della batteria del Vacuum S12', 2, 'Autonomia della batteria', 'Recensione Vacuum S12 di Nik0');

-- Inserimento delle immagini per la sezione "Design" della recensione del Vacuum S12 di Nik0
INSERT INTO immagine_sezione (URL, descrizione, posizione, sezione, recensione)
VALUES ('URL_immagine31', 'Immagine del design del Vacuum S12', 1, 'Design', 'Recensione Vacuum S12 di Nik0'),
       ('URL_immagine32', 'Immagine dettagliata del design del Vacuum S12', 2, 'Design', 'Recensione Vacuum S12 di Nik0');

INSERT INTO pro (frase, recensione)
VALUES ('Qualità video eccezionale', 'Recensione Kiyo Pro Ultra di Nik0'),
       ('Regolazione automatica dell''illuminazione', 'Recensione Kiyo Pro Ultra di Nik0'),
       ('Flessibilità di montaggio', 'Recensione Kiyo Pro Ultra di Nik0');

-- Inserimento dei punti positivi per la recensione del Surface Laptop 5 di Vezio
INSERT INTO pro (frase, recensione)
VALUES ('Design elegante e resistente', 'Recensione Surface Laptop 5 di Vezio'),
       ('Prestazioni solide', 'Recensione Surface Laptop 5 di Vezio'),
       ('Schermo di alta qualità', 'Recensione Surface Laptop 5 di Vezio');

-- Inserimento dei punti positivi per la recensione della Sinapsi di ciso
INSERT INTO pro (frase, recensione)
VALUES ('Ampia gamma di funzionalità', 'Recensione Sinapsi di ciso'),
       ('Buona qualità audio', 'Recensione Sinapsi di ciso'),
       ('Facile da configurare', 'Recensione Sinapsi di ciso');

-- Inserimento dei punti positivi per la recensione del 1Control Solo di Lorexae
INSERT INTO pro (frase, recensione)
VALUES ('Design compatto e leggero', 'Recensione 1Control Solo di Lorexae'),
       ('Funzionamento intuitivo', 'Recensione 1Control Solo di Lorexae'),
       ('Ampia compatibilità con i dispositivi', 'Recensione 1Control Solo di Lorexae');

-- Inserimento dei punti positivi per la recensione del Vacuum S12 di Nik0
INSERT INTO pro (frase, recensione)
VALUES ('Elevata potenza di aspirazione', 'Recensione Vacuum S12 di Nik0'),
       ('Autonomia della batteria', 'Recensione Vacuum S12 di Nik0'),
       ('Facile da pulire', 'Recensione Vacuum S12 di Nik0');

-- Inserimento dei punti positivi per la recensione dell'iPhone 13 di Vezio
INSERT INTO pro (frase, recensione)
VALUES ('Performance elevate', 'Recensione iPhone 13 di Vezio'),
       ('Fotocamera di qualità', 'Recensione iPhone 13 di Vezio'),
       ('Display brillante e nitido', 'Recensione iPhone 13 di Vezio');

-- Inserimento dei punti positivi per la recensione del Galaxy S22 di ciso
INSERT INTO pro (frase, recensione)
VALUES ('Potente processore', 'Recensione Galaxy S22 di ciso'),
       ('Display di alta qualità', 'Recensione Galaxy S22 di ciso'),
       ('Ampia capacità di archiviazione', 'Recensione Galaxy S22 di ciso');

-- Inserimento dei punti positivi per la recensione della PlayStation 5 Pro di Lorexae
INSERT INTO pro (frase, recensione)
VALUES ('Grafica di livello superiore', 'Recensione PlayStation 5 Pro di Lorexae'),
       ('Tempi di caricamento rapidi', 'Recensione PlayStation 5 Pro di Lorexae'),
       ('Ampia selezione di giochi', 'Recensione PlayStation 5 Pro di Lorexae');

-- Inserimento dei punti positivi per la recensione dell'EOS R5 di Nik0
INSERT INTO pro (frase, recensione)
VALUES ('Qualità delle immagini eccezionale', 'Recensione EOS R5 di Nik0'),
       ('Ampia gamma dinamica', 'Recensione EOS R5 di Nik0'),
       ('Buona gestione del rumore', 'Recensione EOS R5 di Nik0');

-- Inserimento dei punti positivi per la recensione delle Air Max 2023 di Vezio
INSERT INTO pro (frase, recensione)
VALUES ('Comfort durante la corsa', 'Recensione Air Max 2023 di Vezio'),
       ('Design alla moda', 'Recensione Air Max 2023 di Vezio'),
       ('Buona ammortizzazione', 'Recensione Air Max 2023 di Vezio');


INSERT INTO contro (frase, recensione)
VALUES ('Prezzo elevato', 'Recensione Kiyo Pro Ultra di Nik0'),
       ('Dimensioni ingombranti', 'Recensione Kiyo Pro Ultra di Nik0'),
       ('Supporto software limitato', 'Recensione Kiyo Pro Ultra di Nik0');

-- Inserimento dei punti negativi per la recensione del Surface Laptop 5 di Vezio
INSERT INTO contro (frase, recensione)
VALUES ('Durata della batteria limitata', 'Recensione Surface Laptop 5 di Vezio'),
       ('Prestazioni inferiori rispetto ad altri dispositivi simili', 'Recensione Surface Laptop 5 di Vezio'),
       ('Memoria interna non espandibile', 'Recensione Surface Laptop 5 di Vezio');

-- Inserimento dei punti negativi per la recensione della Sinapsi di ciso
INSERT INTO contro (frase, recensione)
VALUES ('Interfaccia utente complessa', 'Recensione Sinapsi di ciso'),
       ('Qualità audio migliorabile', 'Recensione Sinapsi di ciso'),
       ('Problemi di connettività', 'Recensione Sinapsi di ciso');

-- Inserimento dei punti negativi per la recensione del 1Control Solo di Lorexae
INSERT INTO contro (frase, recensione)
VALUES ('Limitazioni nell''utilizzo con alcuni dispositivi', 'Recensione 1Control Solo di Lorexae'),
       ('Prezzo elevato rispetto alla concorrenza', 'Recensione 1Control Solo di Lorexae'),
       ('Materiali di costruzione di qualità mediocre', 'Recensione 1Control Solo di Lorexae');

-- Inserimento dei punti negativi per la recensione del Vacuum S12 di Nik0
INSERT INTO contro (frase, recensione)
VALUES ('Autonomia della batteria limitata', 'Recensione Vacuum S12 di Nik0'),
       ('Accessori opzionali costosi', 'Recensione Vacuum S12 di Nik0'),
       ('Rumore durante l''utilizzo', 'Recensione Vacuum S12 di Nik0');

-- Inserimento dei punti negativi per la recensione dell'iPhone 13 di Vezio
INSERT INTO contro (frase, recensione)
VALUES ('Prezzo elevato', 'Recensione iPhone 13 di Vezio'),
       ('Manca il supporto per la ricarica wireless inversa', 'Recensione iPhone 13 di Vezio'),
       ('Memoria non espandibile', 'Recensione iPhone 13 di Vezio');

-- Inserimento dei punti negativi per la recensione del Galaxy S22 di ciso
INSERT INTO contro (frase, recensione)
VALUES ('Bloatware preinstallato', 'Recensione Galaxy S22 di ciso'),
       ('Durata della batteria inferiore alle aspettative', 'Recensione Galaxy S22 di ciso'),
       ('Assenza di un jack audio da 3,5 mm', 'Recensione Galaxy S22 di ciso');

-- Inserimento dei punti negativi per la recensione della PlayStation 5 Pro di Lorexae
INSERT INTO contro (frase, recensione)
VALUES ('Prezzo elevato', 'Recensione PlayStation 5 Pro di Lorexae'),
       ('Spazio di archiviazione limitato', 'Recensione PlayStation 5 Pro di Lorexae'),
       ('Scarsa disponibilità', 'Recensione PlayStation 5 Pro di Lorexae');

-- Inserimento dei punti negativi per la recensione dell'EOS R5 di Nik0
INSERT INTO contro (frase, recensione)
VALUES ('Prezzo elevato', 'Recensione EOS R5 di Nik0'),
       ('Dimensioni e peso ingombranti', 'Recensione EOS R5 di Nik0'),
       ('Scarsa durata della batteria', 'Recensione EOS R5 di Nik0');

-- Inserimento dei punti negativi per la recensione delle Air Max 2023 di Vezio
INSERT INTO contro (frase, recensione)
VALUES ('Prezzo elevato', 'Recensione Air Max 2023 di Vezio'),
       ('Resistenza all''acqua limitata', 'Recensione Air Max 2023 di Vezio'),
       ('Scarsa trazione su superfici scivolose', 'Recensione Air Max 2023 di Vezio');

---

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Estetica', 'Recensione 1Control Solo di Lorexae', 'Design');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Ergonomia', 'Recensione 1Control Solo di Lorexae', 'Usabilità');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Funzioni aggiuntive', 'Recensione 1Control Solo di Lorexae', 'Funzionalità');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Durabilità', 'Recensione Air Max 2023 di Vezio', 'Durata');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Stile', 'Recensione Air Max 2023 di Vezio', 'Stile');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Comfort', 'Recensione Air Max 2023 di Vezio', 'Comfort');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Connessioni', 'Recensione EOS R5 di Nik0', 'Connessioni');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Velocità di scatto', 'Recensione EOS R5 di Nik0', 'Velocità di scatto');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Qualità delle immagini', 'Recensione EOS R5 di Nik0', 'Qualità delle immagini');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Qualità del display', 'Recensione Galaxy S22 di ciso', 'Display');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Durata della batteria', 'Recensione Galaxy S22 di ciso', 'Batteria');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Qualità fotografica', 'Recensione Galaxy S22 di ciso', 'Fotocamera');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Prestazioni generali', 'Recensione iPhone 13 di Vezio', 'Prestazioni');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Qualità fotografica', 'Recensione iPhone 13 di Vezio', 'Fotocamera');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Qualità del display', 'Recensione iPhone 13 di Vezio', 'Schermo');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Risoluzione video', 'Recensione Kiyo Pro Ultra di Nik0', 'Risoluzione');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Frequenza di aggiornamento', 'Recensione Kiyo Pro Ultra di Nik0', 'Frequenza di aggiornamento');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Connettività', 'Recensione Kiyo Pro Ultra di Nik0', 'Connettività');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Esperienza di gioco', 'Recensione PlayStation 5 Pro di Lorexae', 'Esperienza di gioco');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Qualità grafica', 'Recensione PlayStation 5 Pro di Lorexae', 'Grafica');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Prestazioni', 'Recensione PlayStation 5 Pro di Lorexae', 'Prestazioni');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Facilità d''uso', 'Recensione Sinapsi di ciso', 'Facilità d''uso');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Funzionalità', 'Recensione Sinapsi di ciso', 'Funzionalità');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Compatibilità', 'Recensione Sinapsi di ciso', 'Compatibilità');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Design', 'Recensione Surface Laptop 5 di Vezio', 'Design');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Durata della batteria', 'Recensione Surface Laptop 5 di Vezio', 'Durata della batteria');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Prestazioni', 'Recensione Surface Laptop 5 di Vezio', 'Prestazioni');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Autonomia della batteria', 'Recensione Vacuum S12 di Nik0', 'Autonomia della batteria');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Design', 'Recensione Vacuum S12 di Nik0', 'Design');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Potenza di aspirazione', 'Recensione Vacuum S12 di Nik0', 'Potenza di aspirazione');

INSERT INTO aspect (nome, recensione, sezione)
VALUES ('Accessori inclusi', 'Recensione Vacuum S12 di Nik0', 'Accessori inclusi');




INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-1Control-Solo-di-Lorexae', 'Recensione 1Control Solo di Lorexae');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-1Control-Solo-di-Lorexae2', 'Recensione 1Control Solo di Lorexae');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-1Control-Solo-di-Lorexae3', 'Recensione 1Control Solo di Lorexae');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Air-Max-2023-di-Vezio', 'Recensione Air Max 2023 di Vezio');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Air-Max-2023-di-Vezio2', 'Recensione Air Max 2023 di Vezio');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Air-Max-2023-di-Vezio3', 'Recensione Air Max 2023 di Vezio');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-EOS-R5-di-Nik10', 'Recensione EOS R5 di Nik0');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-EOS-R5-di-Nik02', 'Recensione EOS R5 di Nik0');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-EOS-R5-di-Nik03', 'Recensione EOS R5 di Nik0');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Galaxy-S22-di-ciso', 'Recensione Galaxy S22 di ciso');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Galaxy-S22-di-ciso2', 'Recensione Galaxy S22 di ciso');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Galaxy-S22-di-cis3o', 'Recensione Galaxy S22 di ciso');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-iPhone-13-di-Vezio2', 'Recensione iPhone 13 di Vezio');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-iPhone-13-di-Vezio1', 'Recensione iPhone 13 di Vezio');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-iPhone-13-di-Vezio3', 'Recensione iPhone 13 di Vezio');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Kiyo-Pro-Ultra-di-Nik01', 'Recensione Kiyo Pro Ultra di Nik0');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Kiyo-Pro-Ultra-di-Nik021', 'Recensione Kiyo Pro Ultra di Nik0');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Kiyo-Pro-Ultra-di-Nik03', 'Recensione Kiyo Pro Ultra di Nik0');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-PlayStation-5-Pro-di-Lorexae21', 'Recensione PlayStation 5 Pro di Lorexae');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-PlayStation-5-Pro-di-Lorexae162', 'Recensione PlayStation 5 Pro di Lorexae');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-PlayStation-5-Pro-di-Lorexae643', 'Recensione PlayStation 5 Pro di Lorexae');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Sinapsi-di-ciso5', 'Recensione Sinapsi di ciso');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Sinapsi-di-ciso1', 'Recensione Sinapsi di ciso');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Sinapsi-di-ciso2', 'Recensione Sinapsi di ciso');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Surface-Laptop-5-di-Vezio1', 'Recensione Surface Laptop 5 di Vezio');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Surface-Laptop-5-di-Vezio2', 'Recensione Surface Laptop 5 di Vezio');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Surface-Laptop-5-di-Vezio3', 'Recensione Surface Laptop 5 di Vezio');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Vacuum-S12-di-Nik0411', 'Recensione Vacuum S12 di Nik0');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Vacuum-S12-di-Nik02', 'Recensione Vacuum S12 di Nik0');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Vacuum-S12-di-Nik053', 'Recensione Vacuum S12 di Nik0');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Vacuum-S12-di-Nik071', 'Recensione Vacuum S12 di Nik0');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Kiyo-Pro-Ultra-di-Nik0232', 'Recensione Kiyo Pro Ultra di Nik0');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Surface-Laptop-5-di-Vezio23', 'Recensione Surface Laptop 5 di Vezio');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Sinapsi-di-ciso13', 'Recensione Sinapsi di ciso');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-1Control-Solo-di-Lorexae232', 'Recensione 1Control Solo di Lorexae');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Vacuum-S12-di-N9ik01', 'Recensione Vacuum S12 di Nik0');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-iPhone-13-di-Vezi4o2', 'Recensione iPhone 13 di Vezio');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Galaxy-S22-di-ciso3', 'Recensione Galaxy S22 di ciso');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-PlayStation-5-Pro-di-Lorexae671', 'Recensione PlayStation 5 Pro di Lorexae');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-EOS-R5-di-Ni23k02', 'Recensione EOS R5 di Nik0');

INSERT INTO "Link" (url, recensione)
VALUES ('https://www.amazon.com/Recensione-Air-Max-2023-di-Vezi4o3', 'Recensione Air Max 2023 di Vezio');

--


insert into tag values('divertente','il contenuto di questo articolo è ironico');
insert into tag values('utile','il contenuto di questo articolo è educativo');
insert into tag values('informativo','il contenuto di questo articolo è informativo');
insert into tag values('tecnologia','il contenuto di questo articolo tratta di tecnologie');
insert into tag values('design','il contenuto di questo articolo si focalizza anche sul design');

-- Inserimenti per la combinazione tra tag e recensioni specificate
INSERT INTO tag_recensione (tag_parole_chiave, recensione_titolo)
VALUES
    -- Prima recensione
    ('divertente', 'Recensione Kiyo Pro Ultra di Nik0'),
    ('utile', 'Recensione Kiyo Pro Ultra di Nik0'),
    ('design', 'Recensione Kiyo Pro Ultra di Nik0'),

    -- Seconda recensione
    ('divertente', 'Recensione Surface Laptop 5 di Vezio'),
    ('informativo', 'Recensione Surface Laptop 5 di Vezio'),
    ('design', 'Recensione Surface Laptop 5 di Vezio'),

    -- Terza recensione
    ('divertente', 'Recensione Sinapsi di ciso'),
    ('utile', 'Recensione Sinapsi di ciso'),
    ('informativo', 'Recensione Sinapsi di ciso'),
    ('tecnologia', 'Recensione Sinapsi di ciso'),

    -- Quarta recensione
    ('divertente', 'Recensione 1Control Solo di Lorexae'),
    ('informativo', 'Recensione 1Control Solo di Lorexae'),
    ('design', 'Recensione 1Control Solo di Lorexae'),

    -- Quinta recensione
    ('divertente', 'Recensione Vacuum S12 di Nik0'),
    ('utile', 'Recensione Vacuum S12 di Nik0'),
    ('informativo', 'Recensione Vacuum S12 di Nik0'),
    ('design', 'Recensione Vacuum S12 di Nik0');

INSERT INTO tag_recensione (tag_parole_chiave, recensione_titolo)
VALUES
    ('divertente', 'Recensione iPhone 13 di Vezio'),
    ('utile', 'Recensione iPhone 13 di Vezio'),
    ('informativo', 'Recensione iPhone 13 di Vezio'),
    ('tecnologia', 'Recensione iPhone 13 di Vezio'),
    ('design', 'Recensione iPhone 13 di Vezio');

-- Settima recensione
INSERT INTO tag_recensione (tag_parole_chiave, recensione_titolo)
VALUES
    ('divertente', 'Recensione Galaxy S22 di ciso'),
    ('utile', 'Recensione Galaxy S22 di ciso'),
    ('informativo', 'Recensione Galaxy S22 di ciso'),
    ('tecnologia', 'Recensione Galaxy S22 di ciso'),
    ('design', 'Recensione Galaxy S22 di ciso');

-- Ottava recensione
INSERT INTO tag_recensione (tag_parole_chiave, recensione_titolo)
VALUES
    ('divertente', 'Recensione PlayStation 5 Pro di Lorexae'),
    ('informativo', 'Recensione PlayStation 5 Pro di Lorexae'),
    ('design', 'Recensione PlayStation 5 Pro di Lorexae');

-- Nona recensione
INSERT INTO tag_recensione (tag_parole_chiave, recensione_titolo)
VALUES
    ('divertente', 'Recensione EOS R5 di Nik0'),
    ('utile', 'Recensione EOS R5 di Nik0'),
    ('informativo', 'Recensione EOS R5 di Nik0'),
    ('tecnologia', 'Recensione EOS R5 di Nik0');

-- Decima recensione
INSERT INTO tag_recensione (tag_parole_chiave, recensione_titolo)
VALUES
    ('divertente', 'Recensione Air Max 2023 di Vezio'),
    ('informativo', 'Recensione Air Max 2023 di Vezio'),
    ('tecnologia', 'Recensione Air Max 2023 di Vezio');


-- Prima recensione - Pro
INSERT INTO Pro (Frase, Recensione)
VALUES ('Prestazioni elevate', 'Recensione iPhone 13 di Lorexae');

-- Prima recensione - Contro
INSERT INTO Contro (Frase, Recensione)
VALUES ('Prezzo elevato', 'Recensione iPhone 13 di Lorexae');

-- Seconda recensione - Pro
INSERT INTO Pro (Frase, Recensione)
VALUES ('Elevata potenza di elaborazione', 'Recensione MacBook Pro di ciso');

-- Seconda recensione - Contro
INSERT INTO Contro (Frase, Recensione)
VALUES ('Costo elevato', 'Recensione MacBook Pro di ciso');

-- Terza recensione - Pro
INSERT INTO Pro (Frase, Recensione)
VALUES ('Fotocamera di qualità', 'Recensione Galaxy S22 di Lorexae');

-- Terza recensione - Contro
INSERT INTO Contro (Frase, Recensione)
VALUES ('Durata della batteria limitata', 'Recensione Galaxy S22 di Lorexae');

-- Quarta recensione - Pro
INSERT INTO Pro (Frase, Recensione)
VALUES ('Display di alta qualità', 'Recensione Galaxy Tab S8 di ciso');

-- Quarta recensione - Contro
INSERT INTO Contro (Frase, Recensione)
VALUES ('Limitate opzioni di connettività', 'Recensione Galaxy Tab S8 di ciso');

-- Tabella immagine_recensione_libera
-- Prima recensione
INSERT INTO immagine_recensione_libera (URL, descrizione, posizione, recensione)
VALUES ('http://example.com/image1.jpg', 'Immagine del prodotto', 1, 'Recensione iPhone 13 di Lorexae');

-- Seconda recensione
INSERT INTO immagine_recensione_libera (URL, descrizione, posizione, recensione)
VALUES ('http://example.com/image2.jpg', 'Immagine di utilizzo', 1, 'Recensione MacBook Pro di ciso');

-- Terza recensione
INSERT INTO immagine_recensione_libera (URL, descrizione, posizione, recensione)
VALUES ('http://example.com/image3.jpg', 'Immagine del prodotto', 1, 'Recensione Galaxy S22 di Lorexae');

-- Quarta recensione
INSERT INTO immagine_recensione_libera (URL, descrizione, posizione, recensione)
VALUES ('http://example.com/image4.jpg', 'Immagine del prodotto', 1, 'Recensione Galaxy Tab S8 di ciso');



INSERT INTO video (URL, recensione)
VALUES ('http://example.com/video1.mp4', 'Recensione iPhone 13 di Lorexae');


INSERT INTO video (URL, recensione)
VALUES ('http://example.com/video2.mp4', 'Recensione MacBook Pro di ciso');


INSERT INTO video (URL, recensione)
VALUES ('http://example.com/video3.mp4', 'Recensione Galaxy S22 di Lorexae');

INSERT INTO video (URL, recensione)
VALUES ('http://example.com/video4.mp4', 'Recensione Galaxy Tab S8 di ciso');

	








insert into utente values('Marco','marco@mail.it'),('Franco','franco@mail.it'),('Luigi','luigi@mail.it');
insert into utente values('Raff','raff@mail.it'),('Domi','domi@mail.it'),('crock','crock@mail.it'),('franci','franci@mail.it');

INSERT INTO Commento (Mi_piace, Non_mi_piace, codice, Data_pubblicazione, Orario, Recensione, Utente, Testo)
VALUES (10, 2, 1, '2023-06-07', '10:00:00', 'Recensione iPhone 13 di Vezio', 'Marco', 'Questo iPhone è davvero fantastico! Sono rimasto impressionato dalle sue prestazioni.');

INSERT INTO Commento (Mi_piace, Non_mi_piace, codice, Data_pubblicazione, Orario, Recensione, Utente, Testo)
VALUES (5, 1, 2, '2023-06-08', '14:30:00', 'Recensione iPhone 13 di Vezio', 'Franco', 'La fotocamera del nuovo iPhone è eccezionale. Scatta foto incredibili in qualsiasi condizione di luce.');

INSERT INTO Commento (Mi_piace, Non_mi_piace, codice, Data_pubblicazione, Orario, Recensione, Utente, Testo)
VALUES (8, 1, 3, '2023-06-09', '09:45:00', 'Recensione iPhone 13 di Vezio', 'Luigi', 'Non sono rimasto completamente soddisfatto della durata della batteria. Avrei sperato in un''autonomia maggiore.');	

INSERT INTO Commento (Mi_piace, Non_mi_piace, codice, Data_pubblicazione, Orario, Recensione, Utente, Testo)
VALUES (5, 2, 4, CURRENT_DATE, CURRENT_TIME, 'Recensione iPhone 13 di Vezio', 'Raff', 'La batteria l''ho trovata appropriata');

INSERT INTO Commento (Mi_piace, Non_mi_piace, codice, Data_pubblicazione, Orario, Recensione, Utente, Testo)
VALUES (10, 1, 5, CURRENT_DATE, CURRENT_TIME, 'Recensione iPhone 13 di Vezio', 'Domi', 'Completamente d''accordo la batteria è pessima.');

INSERT INTO Commento (Mi_piace, Non_mi_piace, codice, Data_pubblicazione, Orario, Recensione, Utente, Testo)
VALUES (2, 1, 6, CURRENT_DATE, CURRENT_TIME, 'Recensione iPhone 13 di Vezio', 'crock', 'Dipende dall''uso che fai della batteria,per chi usa molto il telefono dura poco ');


INSERT INTO Commento (Mi_piace, Non_mi_piace, codice, Data_pubblicazione, Orario, Recensione, Utente, Testo)
VALUES (5, 2, 7, CURRENT_DATE, CURRENT_TIME, 'Recensione iPhone 13 di Vezio', 'Marco', 'Non mi trovo in accordo,penso che l''apple dovrebbe...');

INSERT INTO Commento (Mi_piace, Non_mi_piace, codice, Data_pubblicazione, Orario, Recensione, Utente, Testo)
VALUES (10, 1, 8, CURRENT_DATE, CURRENT_TIME, 'Recensione iPhone 13 di Vezio', 'Franco', 'Ben detto.');

INSERT INTO Commento (Mi_piace, Non_mi_piace, codice, Data_pubblicazione, Orario, Recensione, Utente, Testo)
VALUES (2, 1, 9, CURRENT_DATE, CURRENT_TIME, 'Recensione iPhone 13 di Vezio', 'Luigi', 'Giusto!.');

insert into commento values(1,1,10,CURRENT_DATE,CURRENT_TIME,'Recensione iPhone 13 di Vezio','Luigi','sono contento di sapere che non sono l''unico a pensarla così!');

insert into commento values(3,1,11,CURRENT_DATE,CURRENT_TIME,'Recensione iPhone 13 di Vezio','Domi','Siamo in due!');

insert into commento values(3,1,12,CURRENT_DATE,CURRENT_TIME,'Recensione iPhone 13 di Lorexae','Domi','Sono d''accordo, lo schermo è davvero da top di gamma!');

insert into commento values(3,1,13,CURRENT_DATE,CURRENT_TIME,'Recensione iPhone 13 di Lorexae','Luigi','Bah si vede di meglio in giro');

insert into commento values(3,1,14,CURRENT_DATE,CURRENT_TIME,'Recensione iPhone 13 di Lorexae','Domi','Per questo prezzo però è assolutamente il meglio');

insert into commento values(3,1,15,CURRENT_DATE,CURRENT_TIME,'Recensione iPhone 13 di Lorexae','Marco','Apple questa volta mi ha deluso');

insert into commento values(3,1,16,CURRENT_DATE,CURRENT_TIME,'Recensione iPhone 13 di Lorexae','Marco','Giusto!');

INSERT INTO Commento (Mi_piace, Non_mi_piace, Data_pubblicazione, Orario, Recensione, Utente, Testo)
VALUES 
    (0, 0, CURRENT_DATE, CURRENT_TIME, 'Recensione MacBook Pro di ciso', 'Raff', 'Questo MacBook Pro è fantastico!'),
    (0, 0, CURRENT_DATE, CURRENT_TIME, 'Recensione Galaxy S22 di Lorexae', 'Domi', 'Il Galaxy S22 è molto potente e ha una fotocamera eccellente.'),
    (0, 0, CURRENT_DATE, CURRENT_TIME, 'Recensione Galaxy Tab S8 di ciso', 'crock', 'Il Galaxy Tab S8 è un ottimo tablet con una batteria duratura.'),
    (0, 0, CURRENT_DATE, CURRENT_TIME, 'Recensione Kiyo Pro Ultra di Nik0', 'franci', 'La Kiyo Pro Ultra è la migliore webcam sul mercato.'),
    (0, 0, CURRENT_DATE, CURRENT_TIME, 'Recensione 1Control Solo di Lorexae', 'Raff', 'L''1Control Solo è un controller versatile e di alta qualità.'),
    (0, 0, CURRENT_DATE, CURRENT_TIME, 'Recensione Vacuum S12 di Nik0', 'Domi', 'Il Vacuum S12 è un aspirapolvere intelligente che semplifica la pulizia.'),
    (0, 0, CURRENT_DATE, CURRENT_TIME, 'Recensione PlayStation 5 Pro di Lorexae', 'crock', 'La PlayStation 5 Pro offre prestazioni di gioco eccezionali e grafica avanzata.');



--creiamo il legame tra un nodo e se stesso con profondità 0
insert into risposta(re,answer,livello)
select commento.codice as re, commento.codice as answer, 0 from commento;

-- inseriamo solo il legame tra il commento rispondente e il commento risposto, gli altri vengono inseriti col trigger
insert into risposta values(3,4,1),(3,5,1),(4,6,1),(2,7,1),(7,8,1),(5,10,1),(10,11,1),(12,13,1),(13,14,1),(14,16,1);


insert into video_sezione values('youtube/video/designsurface.com','Design','Recensione Surface Laptop 5 di Vezio'),
				('youtube/video/designsurface2.com','Design','Recensione Surface Laptop 5 di Vezio');



insert into contatto values('twitter.com/Nik0','Nik0'),('instragram.com/Nik0','Nik0'),
			   ('facebook.com/ciso','ciso'),('youtube.com/ciso','ciso');

insert into audio values('spotify.com/smartpodcastS22','Recensione Galaxy S22 di Lorexae'),
			('soundcloud.com/audiorecordingS22','Recensione Galaxy S22 di Lorexae');


insert into audio_sezione values('soundcloud.com/recordingPS5','Esperienza di gioco','Recensione PlayStation 5 Pro di Lorexae'),
				('spotify.com/podcastsmartPS5.com','Esperienza di gioco','Recensione PlayStation 5 Pro di Lorexae');



