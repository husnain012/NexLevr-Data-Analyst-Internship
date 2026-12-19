# Marketing Performance Dashboard | Power BI

## Project Overview

Developed an interactive, two-page Marketing Performance Dashboard as part of the **NexLevr Data Analyst Internship**.

The project analyzes 2,060 records across three datasets to evaluate website traffic, conversions, marketing campaign spending, return on ad spend (ROAS), and content performance.

The dashboard demonstrates an end-to-end business intelligence workflow, including data preparation, validation, data modeling, KPI development, and interactive reporting.

## Business Problem

Marketing teams need to monitor traffic acquisition, campaign efficiency, advertising expenditure, and content performance to identify opportunities for improvement.

This dashboard provides a centralized analytical view of these metrics to support marketing performance monitoring, campaign evaluation, and resource allocation.

## Business Objectives

- Monitor website traffic and conversion performance.
- Identify leading traffic acquisition channels.
- Evaluate advertising expenditure and campaign ROAS.
- Identify opportunities to improve marketing budget allocation.
- Analyze content engagement and click performance.
- Support data-driven marketing decisions through interactive reporting.

## Tools & Technologies

- **Power BI:** Dashboard development and data visualization
- **Power Query:** Data cleaning, transformation, and validation
- **DAX:** KPI calculations and analytical measures
- **Data Modeling:** Star-schema-style relationships with shared dimension tables

## Datasets

| Dataset | Records | Source | Description |
|---|---:|---|---|
| marketing-campaigns.csv | 1,000 | DataBrighten | Campaign spend, revenue, conversions, impressions, and clicks |
| website-traffic.csv | 1,000 | DataBrighten | Website sessions, traffic channels, conversions, and revenue |
| content-performance.csv | 60 | Self-Generated (Synthetic Data) | Content impressions, clicks, and engagements |
| **Total** | **2,060** | | |

**Note:** The marketing campaigns and website traffic datasets were obtained from DataBrighten, while the content performance dataset was generated specifically for this project to fulfill the content analysis requirement.

All three datasets are used for demonstration and portfolio purposes and should not be treated as an integrated marketing attribution system.

## Data Cleaning & Preparation

Performed data preparation using Power Query:

- Checked for missing values and errors.
- Verified column data types.
- Checked duplicate records using appropriate unique identifiers.
- Validated date ranges and business rules.
- Verified nonnegative numerical values and relevant metric constraints.
- Confirmed that all records passed the defined validation checks.

## Data Modeling

Created two shared dimension tables to support consistent filtering and analytical reporting.

### DimDate

- Contains Year, Quarter, Month, and Year-Month.
- Connected to website traffic, marketing campaigns, and content performance.
- Enables date-based filtering and trend analysis.

### DimChannel

- Contains distinct marketing channels.
- Connected to website traffic and marketing campaigns.
- Enables channel-level performance analysis.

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

Key analytical measures developed:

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

## Key Performance Highlights

| Metric | Result |
|---|---|
| Total Records Analyzed | 2,060 |
| Overall Campaign ROAS | 3.39x |
| Leading Website Traffic Channel | Organic Search |
| Highest Campaign ROAS | Email — 5.25x |
| Affiliate Campaign ROAS | 4.98x |
| Highest Advertising Spend | Social — $1.72M |
| Top Content by Clicks | Limited-Time Promotion 2 — 2.8K |

## Key Business Findings

### 1. Website Traffic Acquisition

Organic Search generates the highest website traffic, followed by Direct traffic, highlighting their importance as acquisition channels within the dataset.

### 2. Website Traffic Trends

Website traffic increases from approximately 31K sessions in February 2024 to 37K in May 2024 before declining to approximately 17K in June.

The completeness of the June reporting period should be verified before interpreting this decline as a performance issue.

### 3. Campaign Advertising Efficiency

Email records the highest campaign ROAS at approximately 5.25x, followed by Affiliate at 4.98x.

Both channels outperform the displayed overall campaign ROAS of 3.39x.

### 4. Advertising Budget Distribution

Social accounts for the highest advertising expenditure at approximately $1.72M.

Its spending should be evaluated alongside campaign revenue, ROAS, and other relevant performance metrics to assess advertising efficiency.

### 5. Overall Campaign Performance

The overall campaign ROAS is approximately 3.39x, representing $3.39 in recorded campaign revenue for every $1 of advertising expenditure.

### 6. Content Performance

Limited-Time Promotion 2 ranks highest by content clicks, generating approximately 2.8K clicks within the synthetic content dataset.

## Business Recommendations

| Key Finding | Recommended Business Action |
|---|---|
| Organic Search leads website traffic | Evaluate SEO performance and conversion quality to identify sustainable organic growth opportunities. |
| Email achieves the highest ROAS at 5.25x | Assess campaign scalability and test additional budget allocation while monitoring incremental returns. |
| Affiliate achieves a ROAS of 4.98x | Evaluate affiliate partnerships and opportunities to expand efficient campaigns. |
| Social records the highest advertising spend | Review campaign-level efficiency, audience targeting, and budget allocation. |
| Website traffic declines in June | Verify reporting completeness before investigating acquisition performance. |
| Promotional content generates the highest clicks | Test similar promotional formats and evaluate CTR, engagement, and conversion outcomes where available. |

## Potential Business Impact

The analysis could help marketing teams:

- Improve marketing channel performance monitoring.
- Identify opportunities for more efficient advertising budget allocation.
- Support campaign optimization and performance evaluation.
- Strengthen website traffic and conversion reporting.
- Develop more targeted content strategies.
- Support management-level marketing decisions through interactive reporting.

These recommendations represent potential business applications rather than measured improvements.

## Project Limitations

- The project uses external demo datasets and self-generated synthetic content data.
- The datasets do not represent a unified marketing attribution system.
- ROAS measures recorded campaign revenue relative to advertising spend and does not represent overall profitability.
- Historical ROAS does not guarantee similar returns when campaign budgets increase.
- High traffic or click volume does not necessarily indicate higher conversion performance.
- Campaign date filtering is based on campaign start date rather than daily advertising activity.
- Additional information on acquisition costs, customer lifetime value, attribution, and campaign-level performance would support more comprehensive analysis.

## Project Files

- `Dataset/` — Three CSV datasets
- `PowerBI/dashboard.pbix` — Interactive Power BI dashboard
- `Screenshots/` — Dashboard screenshots

## How to Use

1. Download `PowerBI/dashboard.pbix`.
2. Open the file using Power BI Desktop.
3. If prompted, update the CSV file paths in Power Query to match the downloaded `Dataset` folder.
4. Use the Year, Channel, and Platform slicers to explore the dashboard.

## Key Learnings

- Cleaning and validating multiple datasets using Power Query.
- Building shared dimension tables and one-to-many relationships.
- Developing reusable DAX measures for marketing KPIs.
- Analyzing website traffic, campaign efficiency, and content performance.
- Designing interactive, multi-page business intelligence dashboards.
- Translating marketing performance metrics into actionable business recommendations.

## Skills Demonstrated

- Power BI
- Power Query
- DAX
- Data Cleaning and Validation
- Data Modeling
- KPI Development
- Marketing Analytics
- Campaign Performance Analysis
- Business Intelligence
- Data Visualization
- Business Analysis

## Project Context

**Internship:** NexLevr Data Analyst Internship

**Track:** Intermediate

**Project / Quest 1:** Marketing Dashboard

**Tools:** Power BI, Power Query, DAX

This project demonstrates practical experience in transforming marketing data into structured, interactive business intelligence reports and decision-support insights.
