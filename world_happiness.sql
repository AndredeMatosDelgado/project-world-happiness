CREATE DATABASE IF NOT EXISTS world_happiness_project;

USE world_happiness_project;

DROP TABLE IF EXISTS countries;
DROP TABLE IF EXISTS life_expectancy;
DROP TABLE IF EXISTS gdp;
DROP TABLE IF EXISTS corruption;
DROP TABLE IF EXISTS generosity;
DROP TABLE IF EXISTS freedom;
DROP TABLE IF EXISTS social_support;
DROP TABLE IF EXISTS happiness;

CREATE TABLE countries
( country_id  INT PRIMARY KEY,
country_name VARCHAR(100) NOT NULL UNIQUE);

CREATE TABLE life_expectancy
( country_id INT PRIMARY KEY,
le_2015 DECIMAL(6,4),
le_2016 DECIMAL(6,4),
le_2017 DECIMAL(6,4),
le_2018 DECIMAL(6,4),
le_2019 DECIMAL(6,4),
FOREIGN KEY (country_id) REFERENCES countries(country_id));

CREATE TABLE gdp
( country_id INT PRIMARY KEY,
gdp_2015 DECIMAL(6,4),
gdp_2016 DECIMAL(6,4),
gdp_2017 DECIMAL(6,4),
gdp_2018 DECIMAL(6,4),
gdp_2019 DECIMAL(6,4),
FOREIGN KEY (country_id) REFERENCES countries(country_id));

CREATE TABLE corruption
( country_id INT PRIMARY KEY,
c_2015 DECIMAL(6,4),
c_2016 DECIMAL(6,4),
c_2017 DECIMAL(6,4),
c_2018 DECIMAL(6,4),
c_2019 DECIMAL(6,4),
FOREIGN KEY (country_id) REFERENCES countries(country_id));

CREATE TABLE generosity
( country_id INT PRIMARY KEY,
g_2015 DECIMAL(6,4),
g_2016 DECIMAL(6,4),
g_2017 DECIMAL(6,4),
g_2018 DECIMAL(6,4),
g_2019 DECIMAL(6,4),
FOREIGN KEY (country_id) REFERENCES countries(country_id));

CREATE TABLE freedom
( country_id INT PRIMARY KEY,
f_2015 DECIMAL(6,4),
f_2016 DECIMAL(6,4),
f_2017 DECIMAL(6,4),
f_2018 DECIMAL(6,4),
f_2019 DECIMAL(6,4),
FOREIGN KEY (country_id) REFERENCES countries(country_id));

CREATE TABLE social_support
( country_id INT PRIMARY KEY,
ss_2015 DECIMAL(6,4),
ss_2016 DECIMAL(6,4),
ss_2017 DECIMAL(6,4),
ss_2018 DECIMAL(6,4),
ss_2019 DECIMAL(6,4),
FOREIGN KEY (country_id) REFERENCES countries(country_id));

CREATE TABLE happiness
( country_id INT PRIMARY KEY,
sum_2015 DECIMAL(6,4),
sum_2016 DECIMAL(6,4),
sum_2017 DECIMAL(6,4),
sum_2018 DECIMAL(6,4),
sum_2019 DECIMAL(6,4),
FOREIGN KEY (country_id) REFERENCES countries(country_id));


SELECT *
FROM social_support
ORDER BY ss_2015 DESC;


-- AVERAGE TOP SCORE OF HAPPINESS

SELECT c.country_name, (h.sum_2015 + h.sum_2016 + h.sum_2017 + h.sum_2018 + h.sum_2019)/ 5 AS avg_happiness
FROM countries AS c
JOIN happiness AS h ON c.country_id = h.country_id
ORDER BY avg_happiness DESC
LIMIT 10;

-- AVERAGE TOP SCORE OF TRUST IN GOVERNMENT

SELECT co.country_name, (c_2015 + c_2016 + c_2017 + c_2018 + c_2019)/ 5 AS avg_trust_in_government
FROM countries AS co
JOIN corruption AS c ON co.country_id = c.country_id
ORDER BY avg_trust_in_government DESC
LIMIT 10;

-- AVERAGE TOP SCORE OF FREEDOM

SELECT co.country_name, (f_2015 + f_2016 + f_2017 + f_2018 + f_2019)/ 5 AS avg_freedom
FROM countries AS co
JOIN freedom AS f ON co.country_id = f.country_id
ORDER BY avg_freedom DESC
LIMIT 10;

-- AVERAGE TOP SCORE OF GDP

SELECT co.country_name, (gdp_2015 + gdp_2016 + gdp_2017 + gdp_2018 + gdp_2019)/ 5 AS avg_gdp
FROM countries AS co
JOIN gdp ON co.country_id = gdp.country_id
ORDER BY avg_gdp DESC
LIMIT 10;

-- AVERAGE TOP SCORE OF GENEROSITY

SELECT co.country_name, (g_2015 + g_2016 + g_2017 + g_2018 + g_2019)/ 5 AS avg_generosity
FROM countries AS co
JOIN generosity AS g ON co.country_id = g.country_id
ORDER BY avg_generosity DESC
LIMIT 10;

-- AVERAGE TOP SCORE OF LIFE EXPECTANCY

SELECT co.country_name, (le_2015 + le_2016 + le_2017 + le_2018 + le_2019)/ 5 AS avg_life_expectancy
FROM countries AS co
JOIN life_expectancy AS le ON co.country_id = le.country_id
ORDER BY avg_life_expectancy DESC
LIMIT 10;

-- AVERAGE TOP SCORE OF SOCIAL AND FAMILY SUPPORT

SELECT co.country_name, (ss_2015 + ss_2016 + ss_2017 + ss_2018 + ss_2019)/ 5 AS avg_social_support
FROM countries AS co
JOIN social_support AS ss ON co.country_id = ss.country_id
ORDER BY avg_social_support DESC
LIMIT 10;