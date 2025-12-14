-- CREATE SCHEMA pandemic;

-- USE pandemic;

-- SELECT * FROM infectious_cases LIMIT 10;


-- 


-- CREATE TABLE entities (
--     id INT AUTO_INCREMENT PRIMARY KEY,
--     entity_name VARCHAR(255),
--     entity_code VARCHAR(10)
-- );

-- INSERT INTO entities (entity_name, entity_code)
-- SELECT DISTINCT Entity, Code 
-- FROM infectious_cases;

-- DROP TABLE IF EXISTS infectious_cases_norm;
-- CREATE TABLE infectious_cases_norm (
--     id INT AUTO_INCREMENT PRIMARY KEY,
--     entity_id INT,
--     year INT,
--     number_yaws DOUBLE,
--     polio_cases DOUBLE,
--     cases_guinea_worm DOUBLE,
--     number_rabies DOUBLE,
--     number_malaria DOUBLE,
--     number_hiv DOUBLE,
--     number_tuberculosis DOUBLE,
--     number_smallpox DOUBLE,
--     number_cholera_cases DOUBLE,
--     FOREIGN KEY (entity_id) REFERENCES entities(id)
-- );

-- INSERT INTO infectious_cases_norm (
--     entity_id, year, number_yaws, polio_cases, cases_guinea_worm, 
--     number_rabies, number_malaria, number_hiv, number_tuberculosis, 
--     number_smallpox, number_cholera_cases
-- )
-- SELECT 
--     e.id, 
--     ic.Year,
--     NULLIF(ic.Number_yaws, ''), 
--     NULLIF(ic.polio_cases, ''), 
--     NULLIF(ic.cases_guinea_worm, ''), 
--     NULLIF(ic.Number_rabies, ''), 
--     NULLIF(ic.Number_malaria, ''), 
--     NULLIF(ic.Number_hiv, ''), 
--     NULLIF(ic.Number_tuberculosis, ''), 
--     NULLIF(ic.Number_smallpox, ''), 
--     NULLIF(ic.Number_cholera_cases, '')
-- FROM infectious_cases ic
-- JOIN entities e ON ic.Entity = e.entity_name;


--


-- SELECT 
--     e.entity_name,
--     e.entity_code,
--     AVG(icn.number_rabies) AS avg_rabies,
--     MIN(icn.number_rabies) AS min_rabies,
--     MAX(icn.number_rabies) AS max_rabies,
--     SUM(icn.number_rabies) AS sum_rabies
-- FROM infectious_cases_norm icn
-- JOIN entities e ON icn.entity_id = e.id
-- WHERE icn.number_rabies IS NOT NULL
-- GROUP BY e.entity_name, e.entity_code
-- ORDER BY avg_rabies DESC
-- LIMIT 10;


--


-- SELECT 
--     year,
--     MAKEDATE(year, 1) AS start_date, 
--     CURDATE() AS current_date_val,
--     TIMESTAMPDIFF(YEAR, MAKEDATE(year, 1), CURDATE()) AS year_difference
-- FROM infectious_cases_norm
-- LIMIT 10;


--


DROP FUNCTION IF EXISTS CalculateYearDiff;

DELIMITER //

CREATE FUNCTION CalculateYearDiff(input_year INT) 
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE result_diff INT;
    SET result_diff = TIMESTAMPDIFF(YEAR, MAKEDATE(input_year, 1), CURDATE());
    RETURN result_diff;
END //

DELIMITER ;

SELECT 
    year, 
    CalculateYearDiff(year) AS years_passed
FROM infectious_cases_norm
LIMIT 10;
