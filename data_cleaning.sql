
--Project : Medicare Drug Spending Analysis
--Author : Ann Kariuki
--Data Source: CMS Medicare Spending Dashboard
--File 01 : data_cleaning.sql
--Description: Data cleaning and transformation and validation
--==================================================================


--==================================================================
--STEP 1:CREATE CLEAN TABLE
--==================================================================

SELECT*
INTO Medicare_DrugUtilization_clean
FROM dbo.Medicare_DrugUtilization;

-- ==================================================================
--STEP 2: DATA CLEANING
--==================================================================
--Check for null values in key columns
SELECT
COUNT(*) as total_rows,
COUNT(Brnd_Name) AS brand_count,
COUNT(Gnrc_Name) AS generic_ccount
FROM Medicare_DrugUtilization_clean


--Check for duplicates
WITH cte AS (
SELECT*,
ROW_NUMBER() OVER(
PARTITION BY Brnd_Name,
Gnrc_Name,
Tot_mftr,
Mftr_Name,
Year,
Tot_Benes,
Tot_Clms,
Tot_spndng,
Avg_Spnd_Per_Bene,
Avg_Spnd_Per_Clm,
Drug_Uses
ORDER BY(SELECT NULL)
)AS rn
FROM Medicare_DrugUtilization_clean
)
SELECT*
FROM cte
WHERE rn > 1;


--Check for invalid numeric values
SELECT*
FROM Medicare_DrugUtilization_clean
WHERE
ISNUMERIC(Tot_Mftr) = 0 OR
ISNUMERIC(Tot_benes) = 0 OR
ISNUMERIC(Tot_Clms) = 0 OR
ISNUMERIC(Tot_spndng) = 0 OR
ISNUMERIC(Avg_Spnd_Per_Bene) = 0 OR
ISNUMERIC(Avg_Spnd_Per_Clm)= 0 ;


--Replace invalid values with Null
UPDATE Medicare_DrugUtilization_clean
SET
Tot_Mftr = CASE WHEN ISNUMERIC(Tot_Mftr)= 1 THEN Tot_Mftr ELSE NULL END,
Tot_Benes = CASE WHEN ISNUMERIC(Tot_benes) = 1 THEN Tot_Benes ELSE NULL END,
Tot_Clms = CASE WHEN ISNUMERIC(Tot_Clms) = 1 THEN Tot_Clms ELSE NULL END,
Tot_Spndng = CASE WHEN ISNUMERIC(Tot_spndng) =1 THEN Tot_Spndng ELSE NULL END,
Avg_Spnd_Per_Bene = CASE WHEN ISNUMERIC(Avg_Spnd_Per_Bene) =1 THEN Avg_Spnd_Per_Bene ELSE NULL END,
Avg_Spnd_Per_Clm = CASE WHEN ISNUMERIC(Avg_Spnd_Per_Clm) =1 THEN Avg_Spnd_Per_Clm ELSE NULL END;


--Converting empty strings to null
UPDATE PortfolioProject..Medicare_DrugUtilization_clean
SET
Tot_Mftr = NULLIF(Tot_Mftr ,''),
Tot_Benes = NULLIF(Tot_Benes,''),
Tot_Clms = NULLIF(Tot_Clms,''),
Tot_Spndng = NULLIF(Tot_Spndng,''),
Avg_Spnd_Per_Bene =NULLIF(Avg_Spnd_Per_Bene,''),
Avg_Spnd_Per_Clm = NULLIF(Avg_Spnd_Per_Clm ,'');

--==================================================================
--STEP 3:DATA TRANSFORMATION (FINAL TABLE)
--=====================================================================

--Fix data types and convert year
--TRY-CAST used to prevent query breaking on non-numeric values
SELECT 
Brnd_Name,
Gnrc_Name,
TRY_CAST(Tot_Mftr AS INT) AS Tot_Mftr,
Mftr_Name,
TRY_CAST(LEFT(Year,4) AS INT) AS Year,
TRY_CAST(Tot_Benes AS INT) AS Tot_Benes,
TRY_CAST(Tot_Clms AS INT) AS Tot_Clms,
TRY_CAST(Tot_Spndng AS FLOAT) AS Tot_Spndng,
TRY_CAST(Avg_Spnd_Per_Bene AS FLOAT) AS Avg_Spnd_Per_Bene,
TRY_CAST(Avg_Spnd_Per_Clm AS FLOAT) AS Avg_Spnd_Per_Clm,
Drug_Uses
INTO Medicare_DrugUtilization_Final
FROM Medicare_DrugUtilization_clean;


--Standardize text fields ;remove spaces
UPDATE Medicare_DrugUtilization_Final
SET 
Brnd_Name = TRIM(Brnd_Name),
Gnrc_Name = TRIM(Gnrc_Name),
Mftr_Name = TRIM(Mftr_Name);


--Remove inconsistent quotation marks
UPDATE Medicare_DrugUtilization_Final
SET 
Brnd_Name = REPLACE(TRIM(Brnd_Name), '"', ''),
Gnrc_Name = REPLACE(TRIM(Gnrc_Name), '"', ''),
Mftr_Name = REPLACE(TRIM(Mftr_Name), '"', '');


--=================================================================
--Step 4:DATA VALIDATION
-==================================================================

--Validate year column
SELECT DISTINCT Year
FROM dbo.Medicare_DrugUtilization_Final
ORDER BY YEAR;

--Check row count
SELECT COUNT(*) AS total_rows
FROM Medicare_DrugUtilization_Final;

--Check for nulls in key columns
SELECT 
COUNT(*) AS total_rows,
COUNT(Tot_Mftr) AS mftr_not_null,
COUNT(Tot_Spndng) AS spending_not_null,
COUNT(Tot_Benes) AS bene_not_null
FROM Medicare_DrugUtilization_Final;

--Check for negative values
SELECT *
FROM Medicare_DrugUtilization_Final
WHERE Tot_Spndng < 0;

--Confirm final row count
SELECT COUNT(*) AS total_rows
FROM dbo. Medicare_DrugUtilization_Final;





