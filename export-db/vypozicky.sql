
CREATE TABLE vypozicky (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pouzivatel_id INT NOT NULL,
    kniha_id INT NOT NULL,
    datum_vypozicky DATE NOT NULL,
    vratena BOOLEAN NOT NULL DEFAULT FALSE,
    poznamka VARCHAR(200)
);

INSERT INTO vypozicky (id, pouzivatel_id, kniha_id, datum_vypozicky, vratena, poznamka) VALUES
(1, 1, 1, '2026-11-10', FALSE, 'Predlzena vypozicka'),
(2, 1, 2, '2026-11-15', TRUE, NULL),
(3, 1, 3, '2026-11-22', FALSE, 'Poskodeny obal');
