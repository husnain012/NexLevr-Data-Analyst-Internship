# Marketing Performance Dashboard | Power BI

## Project Overview

Developed an interactive, two-page Marketing Performance Dashboard as part of the **NEXLEVR Data Analyst Internship**.

The project analyzes website traffic, conversions, marketing campaign spending, return on ad spend (ROAS), and content performance using demo datasets.

**Objective:** Transform marketing data into interactive visualizations that help identify traffic trends, evaluate marketing channels, monitor advertising efficiency, and identify top-performing content.

## Tools & Technologies

- **Power BI:** Dashboard development and data visualization
- **Power Query:** Data cleaning, transformation, and validation
- **DAX:** KPI calculations and analytical measures
- **Data Modeling:** Star-schema-style relationships with shared dimension tables

## Datasets

The project uses three demo datasets:

## Datasets

The project uses three datasets:

| Dataset | Records | Source | Description |
|---|---:|---|---|
| marketing-campaigns.csv | 1,000 | DataBrighten (External Dataset) | Campaign spend, revenue, conversions, impressions, and clicks |
| website-traffic.csv | 1,000 | DataBrighten (External Dataset) | Website sessions, traffic channels, conversions, and revenue |
| content-performance.csv | 60 | Self-Generated (Synthetic Data) | Content impressions, clicks, and engagements |

**Note:** The marketing campaigns and website traffic datasets were obtained from DataBrighten, while the content performance dataset was generated specifically for this project to fulfill the content analysis requirement. All three datasets are used for demonstration and portfolio purposes and should not be treated as an integrated marketing attribution system.

**Note:** These are demo datasets. The content-performance dataset contains synthetic data created for this project. The three datasets are not an integrated attribution system.

## Data Cleaning & Preparation

Performed data preparation using Power Query:

- Checked for missing values and errors.
- Verified column data types.
- Checked duplicate records using appropriate unique identifiers.
- Validated date ranges and business rules.
- Verified nonnegative numerical values and relevant metric constraints.
- Confirmed that all records passed the defined validation checks.

## Data Modeling

Created two shared dimension tables:

**DimDate**
- Contains Year, Quarter, Month, and Year-Month.
- Connected to website traffic, marketing campaigns, and content performance.
- Enables date-based filtering and trend analysis.

**DimChannel**
- Contains distinct marketing channels.
- Connected to website traffic and marketing campaigns.
- Enables channel-level analysis.

Relationships use a one-to-many structure with single-direction filtering.

Campaign data is filtered by campaign start date, website traffic by activity date, and content by publish date.

## Dashboard Pages

### Page 1 — Marketing Performance Overview

**KPIs**
- Total Sessions
- Total Conversions
- Website Conversion Rate
- Total Advertising Spend

**Visualizations**
1. Monthly Website Traffic
2. Traffic by Channel
3. Conversions by Channel

**Features:** Year and Channel slicers, interactive filtering, and tooltips.

### Page 2 — Campaign & Content Performance

**KPIs**
- Campaign Revenue
- Campaign ROAS
- Content Engagement Rate

**Visualizations**
1. Campaign ROAS by Channel
2. Advertising Spend by Channel
3. Top 10 Content by Clicks

**Features:** Year, Channel, and Platform slicers, interactive filtering, and tooltips.

## DAX Measures

Key measures developed:

```dax
Total Sessions =
SUM('website-traffic'[sessions])

Total Conversions =
SUM('website-traffic'[conversions])

Website Conversion Rate =
DIVIDE([Total Conversions], [Total Sessions], 0)

Total Spend =
SUM('marketing-campaigns'[spend])

Campaign Revenue =
SUM('marketing-campaigns'[revenue])

Campaign ROAS =
DIVIDE([Campaign Revenue], [Total Spend], 0)

Content Clicks =
SUM('content-performance'[Clicks])

Content Engagements =
SUM('content-performance'[Engagements])

Content Impressions =
SUM('content-performance'[Impressions])

Content Engagement Rate =
DIVIDE([Content Engagements], [Content Impressions], 0)
```

## Dashboard Findings

Based on the dashboard screenshots:

- Website traffic is highest through **Organic Search**, followed by Direct traffic.
- Website traffic increases from approximately **31K sessions in February 2024 to 37K in May 2024**, before dropping to approximately 17K in June. The June reporting period should be checked before interpreting this decline.
- **Email** shows the highest campaign ROAS at approximately **5.25**, followed by Affiliate at approximately **4.98**.
- **Social** has the highest total advertising spend at approximately **$1.72M**.
- The displayed overall campaign ROAS is approximately **3.39**, meaning $3.39 in recorded campaign revenue for every $1 of advertising spend.
- **Limited-Time Promotion 2** ranks highest by content clicks, with approximately **2.8K clicks**.

These findings describe the demo data and should not be interpreted as real-world marketing results.

## Project Files

- `Dataset/` — Three CSV datasets
- `PowerBI/dashboard.pbix` — Interactive Power BI dashboard
- `Screenshots/` — Dashboard screenshots

## How to Use

1. Download `PowerBI/dashboard.pbix`.
2. Open the file using Power BI Desktop.
3. If prompted, update the CSV file paths in Power Query to match the downloaded `Dataset` folder.
4. Use the Year, Channel, and Platform slicers to explore the dashboard.

## Project Context

**Internship:** NexLevr-Data Analyst Internship  
**Track:** Intermediate  
**Project / Quest 1 :** Marketing Dashboard  
**Tools:** Power BI, Power Query, DAX

This project demonstrates practical experience in data cleaning, validation, data modeling, KPI development, and interactive business intelligence reporting.
