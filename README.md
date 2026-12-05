# World Happiness SQL Project (2015–2019)

## Project Overview
This project explores the World Happiness datasets for 2015–2019 through data cleaning, standardisation, relational schema design, multi-table integration, and SQL-based analysis. It examines national happiness scores and their relationships with economic, social, health, and governance-related indicators across countries and years, including country-level comparisons and changes between 2015 and 2019.

**Data source:** [World Happiness dataset on Kaggle](https://www.kaggle.com/datasets/unsdsn/world-happiness)

## Presentation
https://canva.link/fnzgper1wciye77

## Project Purpose
The purpose is to prepare a consistent set of annual indicator tables from five yearly CSV files (2015–2019), implement a multi-table relational database keyed by country, and use SQL and exploratory analysis to investigate happiness scores, indicator relationships, top performers, and 2015–2019 changes.

## Research Objectives
### General objective
To analyse national happiness scores and their relationships with economic, social, health, and governance-related indicators across countries between 2015 and 2019.

### Specific objectives
- Inspect and understand the annual data files and their fields.
- Standardise field names, data types, and numeric precision across 2015–2019.
- Reshape and organise data by country and year across dedicated indicator tables.
- Design and implement an Entity-Relationship Diagram (ERD) and relational database schema.
- Create tables with appropriate primary/foreign keys, data types, and constraints.
- Load and validate the cleaned data across all tables.
- Analyse happiness scores across years (2015–2019) and countries.
- Explore relationships between happiness and selected indicators.
- Examine indicator patterns in countries whose happiness scores improved or declined.

## Research Questions
1. How did happiness scores change across countries between 2015 and 2019?
2. What relationship exists between GDP-related scores and happiness?
3. How is social support associated with happiness?
4. How is life expectancy associated with happiness?
5. What relationship exists between freedom and happiness?
6. How is generosity associated with happiness?
7. How is the corruption-related indicator associated with happiness?
8. Which countries have relatively high or low happiness scores over the five-year period?
9. Which explanatory indicators changed alongside happiness scores among the improving and declining countries?

## Dataset
- **Source:** Kaggle – World Happiness dataset
- **Period:** 2015–2019
- **Unit of analysis:** Country (with annual columns from `2015` to `2019` across indicator tables)
- **Files:** Five annual CSV files (`2015.csv` through `2019.csv`)

Annual files vary in column names and structure. The preparation step standardises field names, rounds numeric values, and structures each indicator with annual columns (`2015`–`2019`) linked to a central country table.

## Database Design
The schema organises country reference data and seven year-by-year indicator tables around `country_id` (integer identifier).

### `COUNTRY`
Base country reference table.

| Field | Type | Notes |
|---|---|---|
| `country_id` | `INT` | Country identifier (primary key / join key across tables) |
| `country_name` | `VARCHAR` / `STR` | Country name |

### `HAPPINESS`
Annual happiness scores by country (`2015`–`2019`).

| Field | Type | Notes |
|---|---|---|
| `country_id` | `INT` | Primary key / foreign key referencing `COUNTRY` |
| `sum_2015` | `FLOAT` | Happiness score for 2015 |
| `sum_2016` | `FLOAT` | Happiness score for 2016 |
| `sum_2017` | `FLOAT` | Happiness score for 2017 |
| `sum_2018` | `FLOAT` | Happiness score for 2018 |
| `sum_2019` | `FLOAT` | Happiness score for 2019 |

### `GDP`
Annual GDP-related indicator by country (`2015`–`2019`).

| Field | Type | Notes |
|---|---|---|
| `country_id` | `INT` | Identifier / foreign key referencing `COUNTRY` |
| `gdp_2015` | `FLOAT` | GDP indicator for 2015 |
| `gdp_2016` | `FLOAT` | GDP indicator for 2016 |
| `gdp_2017` | `FLOAT` | GDP indicator for 2017 (shown as `gdp 2017` in diagram) |
| `gdp_2018` | `FLOAT` | GDP indicator for 2018 |
| `gdp_2019` | `FLOAT` | GDP indicator for 2019 (shown as `gdp 2019` in diagram) |

### `SOCIAL SUPPORT`
Annual social-support indicator by country (`2015`–`2019`).

| Field | Type | Notes |
|---|---|---|
| `country_id` | `INT` | Identifier / foreign key referencing `COUNTRY` |
| `ss_2015` | `FLOAT` | Social support indicator for 2015 (shown as `ss 2015` in diagram) |
| `ss_2016` | `FLOAT` | Social support indicator for 2016 |
| `ss_2017` | `FLOAT` | Social support indicator for 2017 |
| `ss_2018` | `FLOAT` | Social support indicator for 2018 |
| `ss_2019` | `FLOAT` | Social support indicator for 2019 |

### `LIFE EXPECTANCY`
Annual life-expectancy indicator by country (`2015`–`2019`).

| Field | Type | Notes |
|---|---|---|
| `country_id` | `INT` | Identifier / foreign key referencing `COUNTRY` |
| `le_2015` | `FLOAT` | Life expectancy indicator for 2015 |
| `le_2016` | `FLOAT` | Life expectancy indicator for 2016 |
| `le_2017` | `FLOAT` | Life expectancy indicator for 2017 |
| `le_2018` | `FLOAT` | Life expectancy indicator for 2018 |
| `le_2019` | `FLOAT` | Life expectancy indicator for 2019 |

### `FREEDOM`
Annual freedom indicator by country (`2015`–`2019`).

| Field | Type | Notes |
|---|---|---|
| `country_id` | `INT` | Identifier / foreign key referencing `COUNTRY` |
| `f_2015` | `FLOAT` | Freedom indicator for 2015 (shown as `f 2015` in diagram) |
| `f_2016` | `FLOAT` | Freedom indicator for 2016 |
| `f_2017` | `FLOAT` | Freedom indicator for 2017 |
| `f_2018` | `FLOAT` | Freedom indicator for 2018 |
| `f_2019` | `FLOAT` | Freedom indicator for 2019 |

### `GENEROSITY`
Annual generosity indicator by country (`2015`–`2019`).

| Field | Type | Notes |
|---|---|---|
| `country_id` | `INT` | Identifier / foreign key referencing `COUNTRY` |
| `g_2015` | `FLOAT` | Generosity indicator for 2015 (shown as `q 2015` in diagram) |
| `g_2016` | `FLOAT` | Generosity indicator for 2016 (shown as `g 2016` in diagram) |
| `g_2017` | `FLOAT` | Generosity indicator for 2017 (shown as `g 2017` in diagram) |
| `g_2018` | `FLOAT` | Generosity indicator for 2018 (shown as `g 2018` in diagram) |
| `g_2019` | `FLOAT` | Generosity indicator for 2019 (shown as ` 2019` in diagram) |

### `CORRUPTION`
Annual corruption-related indicator by country (`2015`–`2019`).

| Field | Type | Notes |
|---|---|---|
| `country_id` | `INT` | Identifier / foreign key referencing `COUNTRY` |
| `c_2015` | `FLOAT` | Corruption indicator for 2015 (shown as `2015` in diagram) |
| `c_2016` | `FLOAT` | Corruption indicator for 2016 (shown as `c 2016` in diagram) |
| `c_2017` | `FLOAT` | Corruption indicator for 2017 |
| `c_2018` | `FLOAT` | Corruption indicator for 2018 |
| `c_2019` | `FLOAT` | Corruption indicator for 2019 |

**Relationships:** `COUNTRY` acts as the central country dimension (`country_id`), with each indicator table storing a country's annual values (`2015`–`2019`) keyed by `country_id` (`HAPPINESS` explicitly marks `country_id` as Primary Key in the diagram, and `country_id` should be enforced as Primary Key / Foreign Key across tables in SQL).

## Project Workflow
### 1. Data inspection
- Read the five annual CSV files (`2015.csv`–`2019.csv`) into pandas.
- Inspect columns, shapes, and sample records.
- Review differences between yearly file structures and field names.

### 2. Transform — Data wrangling (Notebook)
- Clean and map annual fields to their respective indicators (`happiness`, `gdp`, `social support`, `life expectancy`, `freedom`, `generosity`, `corruption`).
- Drop unretained fields (such as region, dystopia/residuals, confidence intervals, or standard errors, depending on the cleaning pipeline).
- Round numeric values and assign consistent `country_id` values across all years.
- Shape each indicator's `2015`–`2019` values into the target wide-by-year structure for loading.

### 3. Database design and creation
- Define tables (`COUNTRY`, `HAPPINESS`, `GDP`, `SOCIAL SUPPORT`, `LIFE EXPECTANCY`, `FREEDOM`, `GENEROSITY`, `CORRUPTION`) and column types (`INT`, `FLOAT`, string/text for country name).
- Create the database and tables with primary/foreign keys and constraints (normalising spaces or leading digits in SQL identifiers where required, e.g., backticks or snake_case names).

### 4. Load — Data loading
- Populate `COUNTRY` with `country_id` and `country_name`.
- Load each annual indicator table (`HAPPINESS`, `GDP`, `SOCIAL SUPPORT`, `LIFE EXPECTANCY`, `FREEDOM`, `GENEROSITY`, `CORRUPTION`) matched by `country_id`.
- Validate row counts, `NULL`s, and key integrity.

### 5. SQL queries and analysis
SQL techniques may include:
- Multi-table `JOIN`s on `country_id` to combine `COUNTRY`, `HAPPINESS`, and indicator tables
- Direct year-over-year delta calculations across annual columns (e.g., `sum_2019 - sum_2015`)

## SQL Analysis Questions
- Happiest and least-happy countries by year (`sum_2015` through `sum_2019`).
- Overall and annual average happiness scores across countries.
- Countries with consistently high or low scores across 2015–2019.
- Changes in explanatory indicators (`gdp`, `ss`, `le`, `f`, `g`, `c`) between 2015 and 2019 for the top improvers and decliners.

## Hypotheses and Comparative Analysis Objectives
### Statistical hypotheses
- **H1:** GDP-related scores are positively associated with happiness scores.
- **H2:** Social-support scores are positively associated with happiness scores.
- **H3:** Life-expectancy scores are positively associated with happiness scores.
- **H4:** Freedom scores are positively associated with happiness scores.
- **H5:** Generosity scores are positively associated with happiness scores.
- **H6:** The corruption-related indicator is associated with happiness scores; direction is interpreted only after confirming source definitions and coding.

### Comparative analysis objectives (2015–2019)
- **H7 — Top-performing countries:** Identify the top countries with the highest happiness scores across 2015–2019 and assess score/rank consistency over time.
- **H8 — Greatest improvement:** Identify countries with the largest increase in happiness scores from 2015 to 2019 and examine how their explanatory indicators changed.
- **H9 — Greatest decline:** Identify five countries with the largest decrease in happiness scores from 2015 to 2019 and examine how their explanatory indicators changed.

Association alone does not establish causation; indicator definitions and cross-year comparability should be verified when interpreting results.

## Tools & Technologies
- SQL / MySQL
- Python (`pandas`, `NumPy`)
- Jupyter Notebook
- CSV files
- Git and GitHub
- Flourish (visualisations)

## Data Validation
- Row counts per table and non-null counts per year (`2015`–`2019`).
- Unique `country_id` and `country_name` consistency across all eight tables.
- Absence of duplicate `country_id` entries within each table.
- Referential integrity (`country_id` matching `COUNTRY`) across all indicator tables.
- Verification of column names, data types (`INT` / `FLOAT` / string), and numeric rounding.

## Expected Deliverables
- Schema / ERD documentation
- SQL table creation (`DDL`) and data-loading scripts
- Data cleaning and reshaping notebook
- SQL analysis queries
- Project report, comparative findings (top performers, improvers, decliners), and presentation

## Limitations
- Regional columns are not present in this schema, so regional breakdowns are excluded unless added separately.
- Country coverage can vary across years, resulting in `NULL` values for specific year columns.
- Correlation and descriptive comparisons do not establish causation.

## Source
Kaggle – World Happiness dataset: https://www.kaggle.com/datasets/unsdsn/world-happiness