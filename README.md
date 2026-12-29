# BNPL Credit Risk Analytics

A Business Intelligence and data warehousing project focused on monitoring Buy Now, Pay Later (BNPL) portfolio performance, understanding default patterns, and supporting better-informed lending decisions.

**Academic project | Tunis Business School | 2026–2027**  
**Team:** Ella Added, Ibtihel Touati, Intissar Aissa, Dorsaf Yazidi

## Project at a glance

The project analyzes a BNPL portfolio of **10,345 transactions** across **six countries**, covering **January 2023 to December 2024**. The analysis reports **$41.17M** in total purchase volume and an overall **39.05% default rate**. These figures are portfolio-level results from the project dataset and should not be interpreted as industry-wide benchmarks.

The work combines a SQL Server data warehouse, an SSIS ETL workflow, and Power BI reporting. The objective is descriptive and diagnostic: identify where defaults are concentrated and provide evidence to inform credit-risk monitoring. This repository does not claim to contain a trained machine-learning prediction model.

## Business question

How can a BNPL provider monitor credit risk, understand default patterns across customer and transaction segments, and use these insights to improve lending decisions?

## Solution architecture

- **Source layer:** transaction-level BNPL data (not redistributed in this repository).
- **Data warehouse:** SQL Server database `DW_BNPL` using a star schema.
- **ETL:** three SSIS packages for staging, dimension loading, and fact loading.
- **Analytics:** Power BI dashboard and DAX measures for portfolio and risk monitoring.

### Star schema

The central fact table is `FactBNPL`, with one row per BNPL transaction. It connects to seven dimensions:

- `DimCustomer`
- `DimDate`
- `DimProduct`
- `DimLocation`
- `DimUsage`
- `DimInstallmentPlan`
- `DimRiskBand`

Measures include purchase amount, default flag/count/rate, missed payments, repayment delay, debt-to-income ratio, and risk score.

## Key findings

- **10,345** BNPL transactions.
- **$41.17M** total purchase volume.
- **39.05%** overall default rate.
- **33.81%** high-risk share, as reported in the executive dashboard.
- Default rate by risk band: **15.43% Low**, **43.65% Medium**, and **57.55% High**.

The risk-band results show a clear gradient: higher risk scores are associated with higher observed default rates in this dataset. The findings are descriptive and do not, by themselves, establish causation.

## Repository structure

```text
BNPL-Credit-Risk-Analytics/
├── data/
│   └── README.md
├── docs/
│   └── Project_Overview.pdf
├── powerbi/
│   ├── DAX_Measures_Reference.pdf
│   ├── PowerBI_Dashboard_Export.pdf
│   └── README.md
├── reports/
│   ├── Data_Dictionary.pdf
│   ├── ETL_Technical_Report.pdf
│   ├── Insights_and_Business_Recommendations.pdf
│   └── Measure_Definitions.pdf
├── sql/
│   └── 01_Create_DW_BNPL.sql
├── ssis/
│   ├── 1_Load_Staging.dtsx
│   ├── 2_Load_Dimensions.dtsx
│   └── 3_Load_Fact.dtsx
├── .gitignore
└── README.md
```

## Tools and technologies

- Microsoft SQL Server / SQL Server Management Studio (SSMS)
- SQL Server Integration Services (SSIS)
- Power BI Desktop
- DAX

## How to explore the project

1. Read `docs/Project_Overview.pdf` for the business context and project scope.
2. Review `sql/01_Create_DW_BNPL.sql` for the warehouse table definitions.
3. Review the three `.dtsx` files in `ssis/` for the ETL package workflow.
4. Open `powerbi/PowerBI_Dashboard_Export.pdf` to explore the dashboard pages.
5. Consult the DAX reference, data dictionary, ETL report, and insights report in `powerbi/` and `reports/`.

### Running the SSIS packages

The packages were developed for a local SQL Server environment. Before execution, open them in an appropriate Visual Studio installation with the SSIS Projects extension, configure the SQL Server connection manager for your own instance, and set the CSV Flat File connection to the local source file. The original machine-specific file path has been replaced with a configuration placeholder in the staging package. The source CSV is intentionally not included here; see `data/README.md`.

The SQL script is an exported database-object script, not a fully automated end-to-end setup script. Review its database context and execution order before running it in SSMS.

## Data availability and privacy

The original CSV contains customer-like fields such as user ID, age, monthly income, credit score, location, and repayment behavior. The source and licensing/redistribution status were not established from the supplied project archive, so the raw dataset is not included. The Power BI `.pbix` and SQL Server `.bak` are also excluded from this public-ready package because they may embed or reproduce the underlying records. Add them only after confirming that the dataset is synthetic or otherwise approved for public redistribution, and that you have permission to publish the project files.

## Limitations

- The results describe the supplied project dataset; they should not be generalized to all BNPL providers or markets.
- The risk-band comparisons are observational and do not establish causality.
- The repository contains the dashboard export and DAX documentation, but not the editable `.pbix` file pending data-sharing clearance.
- Reproducing the ETL requires a compatible SQL Server/SSIS environment and local connection configuration.

## Project contributors

Ella Added · Ibtihel Touati · Intissar Aissa · Dorsaf Yazidi

---

*Prepared as an academic Business Intelligence project at Tunis Business School.*
