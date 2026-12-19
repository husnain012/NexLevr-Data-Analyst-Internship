# Social Media Performance Analysis

## Project Overview

This project was completed as Task 2 of my Data Analyst Internship at NEXLEVR. It focuses on analyzing three months of social media performance using Excel and Power Query to identify performance patterns and develop actionable business recommendations.

## Project Context

UrbanThread Apparel is a fictional clothing brand using Instagram and Facebook to promote its products and engage with its audience.

This project simulates a business scenario where the marketing team needs to identify which content formats, platforms, and categories generate stronger engagement and more link clicks.

The analysis supports content planning, marketing resource allocation, and data-driven social media strategy.

## Business Objective

- Identify the most effective content formats for audience engagement.
- Compare Instagram and Facebook performance to support resource allocation.
- Evaluate content categories based on engagement and link clicks.
- Analyze monthly performance trends.
- Develop three actionable recommendations to support social media strategy.

## Dataset

- **Brand:** UrbanThread Apparel (Fictional Brand)
- **Period:** September – November 2026
- **Total Records:** 180 social media posts
- **Platforms:** Instagram and Facebook
- **Data Source:** Synthetic dataset created for analytical practice.

The dataset includes post dates, content types, content categories, posting times, impressions, reach, likes, comments, shares, saves, and link clicks.

## Tools and Technologies

- Microsoft Excel
- Power Query
- PivotTables
- Excel Charts
- Microsoft PowerPoint

## Project Workflow

### 1. Data Cleaning and Validation

- Checked missing values and duplicate records.
- Verified and corrected data types.
- Validated numerical values and reporting dates.
- Applied business rules using Power Query.
- Confirmed zero invalid records against the defined validation rules.

### 2. Exploratory Data Analysis

Created four PivotTables to analyze:

- Content Type Performance
- Platform Performance
- Content Category Performance
- Monthly Social Media Performance

### 3. Calculated Metrics

**Total Engagements**

Total Engagements = Likes + Comments + Shares + Saves

**Aggregate Engagement Rate**

Aggregate Engagement Rate = (Total Engagements / Total Reach) × 100

**Average Clicks per Post**

Average Clicks per Post = Total Link Clicks / Total Posts

### 4. Data Visualization

Developed four charts to communicate analytical findings:

- Engagement Rate by Content Type
- Engagement Rate by Platform
- Engagement Rate by Content Category
- Monthly Engagement Rate Trend

## Overall Performance

| Metric | Result |
|---|---:|
| Total Posts | 180 |
| Total Reach | 984,947 |
| Total Engagements | 47,628 |
| Aggregate Engagement Rate | 4.84% |
| Total Link Clicks | 15,224 |

Total reach represents the sum of individual post reach, not deduplicated audience reach.

## Key Insights and Recommendations

### Insight 1: Reels Drive Stronger Engagement

Reels achieved the highest engagement rate of 5.66%, compared to 2.78% for images. They generated approximately 54.2% of total engagements while representing 35.6% of published posts.

**Recommendation:** Increase the proportion of Reels and test replacing selected image posts with short-form video content.

### Insight 2: Instagram Outperforms Facebook

Despite publishing an equal number of posts, Instagram generated 34.7% higher reach and 40.9% more link clicks than Facebook.

**Recommendation:** Prioritize Instagram for engagement-focused content and product discovery campaigns while maintaining a consistent Facebook presence.

### Insight 3: Content Categories Serve Different Business Goals

Lifestyle content achieved the highest engagement rate of 5.04%, while Promotional content generated 4,874 link clicks, averaging 108.31 clicks per post.

**Recommendation:** Use Lifestyle content to build audience engagement and Promotional content with clear calls to action to encourage website visits.

## Monthly Performance

| Month | Engagement Rate |
|---|---:|
| September | 4.98% |
| October | 4.69% |
| November | 4.83% |

Engagement remained relatively stable throughout the analysis period, with a slight decline in October followed by a partial recovery in November.

## Potential Business Impact

The analysis could help social media marketing teams:

- Improve content planning by prioritizing high-engagement content formats.
- Allocate marketing resources based on platform performance.
- Align content categories with specific engagement and traffic-generation objectives.
- Identify opportunities to improve audience interaction and link click performance.
- Support monthly performance monitoring and content strategy optimization.

These recommendations represent potential business applications rather than measured improvements, as the analysis is based on synthetic data.

## Visualizations

![Social Media Performance Analysis](Screenshots/Visualizations.png)

## Project Deliverables

- [Dataset](Dataset/)
- [Excel Analysis](Excel/)
- [PowerPoint Presentation](Presentation/)
- [Project Screenshots](Screenshots/)

## Limitations

- The dataset is synthetic and does not represent an actual brand's performance.
- Findings describe simulated social media activity.
- Link clicks do not confirm website visits, conversions, or sales.
- Chart source values require manual updates if the underlying data changes.

## Conclusion

This project demonstrates the use of Excel, Power Query, exploratory data analysis, data visualization, and business storytelling to transform social media data into actionable recommendations.

## Author

**Muhammad Husnain**

Data Analyst Intern at NEXLEVR
