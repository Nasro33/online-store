-- ddl for att skriva alla sql kod

USE eshop;


DROP TABLE IF EXISTS kundregistret;
CREATE TABLE kundregistret (
	kundid INT AUTO_INCREMENT,
    fornamn VARCHAR(30),
    efternamn VARCHAR(40),
    mejl VARCHAR(100),
    PRIMARY KEY (kundid)
);


DROP TABLE IF EXISTS produktkategori;
CREATE TABLE produktcategory (
    produktkod INT,
    category VARCHAR(40),
    FOREIGN KEY (produktkod) REFERENCES produkter(produktkod)
);

DROP TABLE IF EXISTS produkter;
CREATE TABLE produkter (
    produktkod INT AUTO_INCREMENT,
    category VARCHAR(40),
    beskrivning VARCHAR(200),
    pris INT,
    antal INT,
    PRIMARY KEY (produktkod)
);


DROP TABLE IF EXISTS lager;
CREATE TABLE lager (
    produktkod INT PRIMARY KEY AUTO_INCREMENT,
    hylla VARCHAR(20),
    antal INT
);


DROP TABLE IF EXISTS handelselog;
CREATE TABLE handelseLog (
	logid INT AUTO_INCREMENT,
    orderdatum DATE,
    plockdatum DATE,
    fakturadatum DATE,
    PRIMARY KEY (logid)
);



DROP TABLE IF EXISTS kund;
CREATE TABLE kund (
	kundid INT AUTO_INCREMENT,
    PRIMARY KEY (kundid),
    FOREIGN KEY (kundid) REFERENCES kundregistret(kundid)
);


DROP TABLE IF EXISTS faktura;
CREATE TABLE faktura(
	fakturaid INT AUTO_INCREMENT,
    produktkod INT,
    antal INT,
    totalPris INT,
    PRIMARY KEY (fakturaid),
    FOREIGN KEY (produktkod) REFERENCES produkter(produktkod)
);


DROP TABLE IF EXISTS plocklista;
CREATE TABLE plocklista (
	plockid INT AUTO_INCREMENT,
    produktkod INT,
    antal INT,
    lagerid INT,
    PRIMARY KEY (plockid),
    FOREIGN KEY (produktkod) REFERENCES produkter(produktkod)
);


DROP TABLE IF EXISTS beställning;
CREATE TABLE beställning (
	orderid INT AUTO_INCREMENT,
    kundid INT,
    plockid INT,
    logid INT,
    fakturaid INT,
    PRIMARY KEY (orderid),
    FOREIGN KEY (kundid) REFERENCES kundregistret(kundid),
    FOREIGN KEY (plockid) REFERENCES plocklista(plockid),
    FOREIGN KEY (logid) REFERENCES handelselog(logid),
    FOREIGN KEY (fakturaid) REFERENCES faktura(fakturaid)
);


-- trigers

CREATE TABLE produkt_logg (
    Tidstämpel TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Händelse TEXT
);

DROP TRIGGER IF EXISTS log_insert_on_produkt;
DELIMITER ;;
CREATE TRIGGER log_insert_on_produkt
AFTER INSERT ON produkter
FOR EACH ROW
BEGIN
    INSERT INTO produkt_logg (Tidstämpel,Händelse)
    VALUES (current_time,CONCAT('Ny produkt lades till med produktid ', NEW.produktkod, '.'));
END;;
DELIMITER ;


DROP TRIGGER IF EXISTS log_update_on_produkt;
DELIMITER ;;
CREATE TRIGGER log_update_on_produkt
AFTER UPDATE ON produkter
FOR EACH ROW
BEGIN
    INSERT INTO produkt_logg (Tidstämpel, Händelse)
    VALUES (current_time, CONCAT('Detaljer om produktid ', NEW.produktkod, ' uppdaterades.'));
END;;

DELIMITER ;

-- PROCEDURE


DROP PROCEDURE IF EXISTS showCategories;
DELIMITER ;;
CREATE PROCEDURE showCategories()
BEGIN
    SELECT category FROM produkter AS category
    GROUP BY category;
END;;
DELIMITER ;
CALL showCategories;


-- Procedures to show product
DROP PROCEDURE IF EXISTS show_products;
DELIMITER ;;

CREATE PROCEDURE show_products ()
BEGIN
    SELECT produktkod, 
           category, 
           beskrivning, 
           pris AS price, 
           antal
    FROM produkter
    ORDER BY produktkod;
END;;
DELIMITER ;
CALL show_products();


-- Procedures to add product

DROP PROCEDURE IF EXISTS insert_product;
DELIMITER ;;

CREATE PROCEDURE insert_product(
    IN p_category VARCHAR(50),
    IN p_namn VARCHAR(50),
    IN p_pris INT,
    IN l_hylla VARCHAR(20)
)
BEGIN
    IF EXISTS (SELECT 1 FROM produkter WHERE beskrivning = p_namn) THEN
        UPDATE produkter 
        SET antal = antal + 1 
        WHERE beskrivning = p_namn;
        
        UPDATE lager 
        SET antal = antal + 1 
        WHERE hylla = l_hylla;
    ELSE
        INSERT INTO produkter (category, beskrivning, pris, antal)
        VALUES (p_category, p_namn, p_pris, 1);
        
        INSERT INTO lager (hylla, antal) 
        VALUES (l_hylla, 1);
    END IF;
END;;

DELIMITER ;


-- get a product


DROP PROCEDURE IF EXISTS get_product;
DELIMITER ;;
CREATE PROCEDURE get_product (
	a_produktkod INT
    )
BEGIN
	SELECT * FROM produkter
		WHERE produktkod = a_produktkod;
END;;

DELIMITER ;


-- Update product

DROP PROCEDURE IF EXISTS update_product;

DELIMITER ;;

CREATE PROCEDURE update_product (
    IN p_produktkod INT,           
    IN p_category VARCHAR(20),
    IN p_beskrivning VARCHAR(200),
    IN p_pris INT,
    IN p_antal INT
)
BEGIN
    UPDATE produkter
    SET category = p_category, beskrivning = p_beskrivning, pris = p_pris, antal = p_antal
    WHERE produktkod = p_produktkod;
END;;

DELIMITER ;


-- Delete a product
DROP PROCEDURE IF EXISTS delete_product;
DELIMITER ;;

CREATE PROCEDURE delete_product (
    IN p_produktkod INT
)
BEGIN 
    DECLARE current_antal INT;
    SELECT antal INTO current_antal 
    FROM produkter 
    WHERE produktkod = p_produktkod;

    IF current_antal > 1 THEN
        UPDATE produkter 
        SET antal = antal - 1 
        WHERE produktkod = p_produktkod;
        
        UPDATE lager 
        SET antal = antal - 1 
        WHERE produktkod = p_produktkod;
        
    ELSE
        DELETE FROM produkter 
        WHERE produktkod = p_produktkod;
        
        DELETE FROM lager 
        WHERE produktkod = p_produktkod;
        
    END IF;
END;;

DELIMITER ;

-- PROCEDURE for showing products in terminal
DROP PROCEDURE IF EXISTS show_allproducts;
DELIMITER ;;
CREATE PROCEDURE show_allproducts ()
BEGIN
    SELECT produktkod,
    category,
    beskrivning,
    antal,
    pris
    from produkter;
END;;
DELIMITER ;
CALL show_allproducts();

-- PROCEDURE for showing shelf
DROP PROCEDURE IF EXISTS show_shelf;
DELIMITER ;;
CREATE PROCEDURE show_shelf ()
BEGIN
    SELECT hylla
    FROM lager;
END;;
DELIMITER ;
CALL show_shelf();


-- PROCEDURE for showing the latest added product
DROP PROCEDURE IF EXISTS log_number;
DELIMITER ;;
CREATE PROCEDURE log_number ()
BEGIN
	SELECT 
        Tidstämpel,
        Händelse
    FROM produkt_logg
    ORDER BY Tidstämpel DESC
    LIMIT 2;
END;;
CALL log_number();
DELIMITER ;

-- PROCEDURE for showing products in inventory
DROP PROCEDURE IF EXISTS show_inventory;
DELIMITER ;;
CREATE PROCEDURE show_inventory ()
BEGIN
    SELECT 
        p.produktkod, 
        p.beskrivning AS produktnamn, 
        l.hylla,
        l.antal
    FROM 
        lager l
        JOIN 
        produkter p ON p.produktkod = l.produktkod;
END;;
DELIMITER ;
CALL show_inventory();


-- triggers if the product is added or updated
DROP TRIGGER IF EXISTS after_product_insert;
DELIMITER ;;
CREATE TRIGGER after_product_insert
AFTER INSERT ON produkter
FOR EACH ROW
BEGIN
    INSERT INTO lager (produktkod, hylla)
    VALUES (NEW.produktkod, 'F');
END;;

DELIMITER ;

-- percedure to filter the products
DROP PROCEDURE IF EXISTS filter_products;
DELIMITER ;;

CREATE PROCEDURE filter_products(IN p_string VARCHAR(100))
BEGIN
    SELECT p.produktkod, p.beskrivning, l.hylla AS lagerhylla
    FROM produkter p
    JOIN lager l ON p.produktkod = l.produktkod
    WHERE p.produktkod LIKE CONCAT('%', p_string, '%')
    OR p.beskrivning LIKE CONCAT('%', p_string, '%')
    OR l.hylla LIKE CONCAT('%', p_string, '%');
END;;

DELIMITER ;

CALL filter_products('1');




-- PROCEDURE to add product
DROP PROCEDURE IF EXISTS inv_add;
DELIMITER ;;
CREATE PROCEDURE inv_add (
    p_kod INT,
    p_hylla VARCHAR(20),
    p_number INT
)
BEGIN
    INSERT INTO
        lager (produktkod, hylla, antal)
    VALUES 
        (p_kod, p_hylla, p_number)
    ON DUPLICATE KEY UPDATE antal = antal + p_number;

    INSERT INTO
        produkter (produktkod, antal)
    VALUES 
        (p_kod, p_number)
    ON DUPLICATE KEY UPDATE antal = antal + p_number;
END;;
DELIMITER ;



-- PROCEDURE to remove product
DROP PROCEDURE IF EXISTS inv_del;
DELIMITER ;;

CREATE PROCEDURE inv_del (
    p_kod INT,
    p_hylla VARCHAR(20),
    p_number INT
)
BEGIN
    UPDATE lager
    SET antal = antal - p_number
    WHERE produktkod = p_kod
      AND hylla = p_hylla;

    UPDATE produkter
    SET antal = antal - p_number
    WHERE produktkod = p_kod;
END;;

DELIMITER ;

