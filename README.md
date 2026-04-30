# Medicare Drug Spending Analysis
## Project Overview
This project analyzes Medicare drug spending data from publicly avaliable CMS Medicare part D spending data (2024-2025) to identify spending patterns,key cost drivers and manufacture contributions
## Tools Used
- **SQL (SQL SSMS)** – Data cleaning and analysis  
- **Power BI** – Data visualization and dashboard  
## project Structure
-data_cleaning.sql → Data cleaning, validation, and final dataset creation
-analysis_queries.sql → Exploratory Data Analysis (EDA) and business insights
-dashboard_screenshot.png → Final dashboard visualization
## Data Cleaning Process
-Created a clean working table
-Removed duplicates and invalid numeric values
-Fixed data types using TRY_CAST and extracted year column
-Standardized text fields (removed spaces and inconsistent characters)
-Validated data for consistency (Year, nulls, negative values)
## Exploratory Data Analysis(EDA)
EDA was performed to show
-Spending distribution across drugs
-Trends in spending over time
-Manufacturer contributions
-Relationship between patient volume and spending
## Key Insights
-Spending is highly concentrated among top 3 drugs(Eliquis,Ozempic &Jardiance) accounting to 50% total expenditure.
-Drugs for rare conditions account to highest cost-per-patient
-Manufacturer spending is concentrated among few companies with BMS Primarycare leading with approximately $34.5b
-High patient volume does not equal to high cost spending.
## Author
**Ann Kariuki**
