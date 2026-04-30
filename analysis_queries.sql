--============================================
--File 02:analysis_queries.sql
--Description:Exploratory data analysis and business 
--insights feeding Power BI Dashboard
--Author:Ann Kariuki
--Data Source:CMS Medicare Spending Dashboard
--Table used:dbo.medicare_DrugUtilization_Final

--===================================================================
--Section 1:EXPLORATORY DATA ANALYSIS (EDA)
--Purpose:Understand data distribution,patterns and trends

--=====================================================================
--1:Top Drugs by Spending
--identify highest cost drugs
--===================================================================
SELECT TOP 10
Brnd_Name,
SUM(Tot_Spndng) AS total_spending
FROM dbo.Medicare_DrugUtilization_Final
GROUP BY Brnd_Name
ORDER BY total_spending DESC;


--================================================================
--2:Total Spending by year 
--show spending trend over time
====================================================================

SELECT
Year,
SUM(Tot_Spndng) AS total_spending
FROM dbo.Medicare_DrugUtilization_Final
GROUP BY Year
ORDER BY Year;


--=================================================================
--3:Top Manufactures by spending
--Identify manufacturers driving total spending
====================================================================

SELECT TOP 10
Mftr_Name,
SUM(Tot_Spndng) AS total_spending
FROM dbo.Medicare_DrugUtilization_Final
GROUP BY Mftr_Name
ORDER BY total_spending DESC;


--=================================================================
--4:Average spending per drug
--Identify expensive drugs per patient
====================================================================

SELECT
Brnd_Name,
AVG(Avg_Spnd_Per_Bene) AS avg_spending
FROM dbo.Medicare_DrugUtilization_Final
GROUP BY Brnd_Name
ORDER BY avg_spending DESC;


--=================================================================
--5:Utilization vs Spending
--Compare patient demand vs cost
====================================================================

SELECT
Brnd_Name,
SUM(Tot_Benes) AS total_patients,
SUM(Tot_Spndng) AS total_spending
FROM DBO.Medicare_DrugUtilization_Final
GROUP BY Brnd_Name
ORDER BY total_spending DESC;


--=================================================================
--SECTION 2:BUSINESS INSIGHTS
--================================================================
-- This section answers key business questions using the final cleaned dataset



====================================================================
-- 1. Top Drugs by Spending
-- ===================================================================
-- Business Question: Which drugs contribute the most to Medicare spending?

SELECT TOP 10
    Brnd_Name,
    SUM(Tot_Spndng) AS total_spending
FROM Medicare_DrugUtilization_Final
GROUP BY Brnd_Name
ORDER BY total_spending DESC;

-- Insight:
-- Spending is highly concentrated among a few drugs, with Eliquis leading,
-- followed by Ozempic and Jardiance, indicating reliance on high-cost chronic treatments.


-- ==============================================================================
-- 2. Most Utilized Drugs by Patients
-- ==============================================================================
-- Business Question: Which drugs have the highest patient usage?

SELECT TOP 10
    Brnd_Name,
    SUM(Tot_Benes) AS total_beneficiaries
FROM Medicare_DrugUtilization_Final
GROUP BY Brnd_Name
ORDER BY total_beneficiaries DESC;

-- Insight:
-- High utilization does not equate to high spending. Drugs like Atorvastatin,
-- Amlodipine, and Levothyroxine serve large patient populations but contribute
-- less to total spending compared to high-cost specialty drugs.


-- ==============================================================================
-- 3. High Cost per Patient
-- ==============================================================================
-- Business Question: Which drugs have the highest cost per patient?

SELECT TOP 10
    Brnd_Name,
    AVG(Avg_Spnd_Per_Bene) AS avg_spending_per_patient
FROM Medicare_DrugUtilization_Final
GROUP BY Brnd_Name
ORDER BY avg_spending_per_patient DESC;

-- Insight:
-- High-cost specialty drugs such as Exondys-51, Strensiq, and Myalept have
-- extremely high per-patient costs, indicating that a small patient group
-- can drive a significant portion of total healthcare spending.


-- ==============================================================================
-- 4. Manufacturer Spending Contribution
-- ==============================================================================
-- Business Question: Which manufacturers contribute most to total spending?

WITH Clean_Manufacturers AS (
    SELECT *
    FROM Medicare_DrugUtilization_Final
    WHERE Mftr_Name IS NOT NULL
      AND Mftr_Name <> 'Overall'
)

SELECT TOP 10
    Mftr_Name,
    SUM(Tot_Spndng) AS total_spending
FROM Clean_Manufacturers
GROUP BY Mftr_Name
ORDER BY total_spending DESC;

-- Insight:
-- Medicare spending is dominated by a small number of pharmaceutical companies,
-- led by BMS Primarycare, followed by Novo Nordisk and Boehringer Ingelheim,
-- reflecting concentration in high-cost drug production.


-- ==============================================================================
-- SUPPORTING VIEW (FOR DASHBOARD USE)
-- ==============================================================================

CREATE VIEW vw_Medicare_Analysis AS
SELECT *
FROM Medicare_DrugUtilization_Final
WHERE Mftr_Name IS NOT NULL
  AND Mftr_Name <> 'Overall';