# The Human Side of Productivity

![The Human Side of Productivity](assets/header-banner.png)

## Exploring the Relationship Between Work Arrangements, Employee Well-being and Productivity

**Author:** Daniella Egbuniwe\
**Domain:** People Analytics · Workforce Analytics · Employee
Well-being\
**Tools:** Microsoft Excel, SQL (MySQL), Power BI\
**Dataset:** 5,000 employee records · 20 columns

> Are we measuring productivity without paying enough attention to the
> people behind it?

------------------------------------------------------------------------

## Executive Summary

This project explores how remote, hybrid and onsite work arrangements
are associated with employee mental health, well-being and productivity.

Using a dataset of 5,000 employee records, I used Excel for initial
exploration and data-quality checks, SQL to investigate patterns and
compare employee groups, and Power BI to communicate the findings
through a two-page interactive dashboard.

The analysis considers reported mental health conditions, stress levels,
work-life balance, social connection, productivity changes and access to
organisational support.

The findings do not point to one work arrangement as clearly better than
the others. Distributions are broadly similar across several well-being
measures, while some differences appear in stress and reported
productivity. The results highlight why organisations should consider
employee experience alongside conventional productivity measures.

**Important:** This is a descriptive analysis of observed associations.
It does not establish that a work arrangement, resource or support
rating causes a particular outcome.

## Project Objectives

-   Explore how reported mental health conditions are distributed across
    remote, hybrid and onsite employees.
-   Compare stress, work-life balance and social connection across work
    arrangements.
-   Examine how reported productivity changes relate to stress and
    employee well-being.
-   Explore how access to mental health resources and perceived company
    support are associated with stress, productivity and work-life
    balance.
-   Translate the findings into practical considerations for
    organisations.

## Research Questions

### Main research question

**How are remote, hybrid and onsite work arrangements associated with
employee mental health, well-being and productivity?**

  --------------------------------------------------------------------------------------
  Focus                   Investigation question  Relevant dataset columns
  ----------------------- ----------------------- --------------------------------------
  Mental health           How are work            `Work_Location`,
                          arrangements associated `Mental_Health_Condition`
                          with reported mental    
                          health conditions?      

  Well-being              How do stress, social   `Work_Location`, `Stress_Level`,
                          isolation and work-life `Social_Isolation_Rating`,
                          balance differ across   `Work_Life_Balance_Rating`
                          work arrangements?      

  Productivity            How does productivity   `Productivity_Change`, `Stress_Level`,
                          change relate to        `Work_Life_Balance_Rating`,
                          employee well-being and `Social_Isolation_Rating`,
                          access to mental health `Access_to_Mental_Health_Resources`
                          support?                
  
  Organisational support  How are access to       `Access_to_Mental_Health_Resources`,
                          mental health resources `Company_Support_for_Remote_Work`,
                          and company support     `Work_Location`
                          associated with         
                          employee well-being and 
                          productivity across     
                          different work          
                          arrangements?    
 
  --------------------------------------------------------------------------------------

## Dataset Overview

The analysis uses a dataset containing **5,000 employee records and 20
columns**.

  --------------------------------------------------------------------------
  Category                            Variables
  ----------------------------------- --------------------------------------
  Work arrangement                    `Work_Location`

  Mental health                       `Mental_Health_Condition`,
                                      `Stress_Level`

  Well-being                          `Work_Life_Balance_Rating`,
                                      `Social_Isolation_Rating`

  Productivity                        `Productivity_Change`
 
  Organisational support              `Access_to_Mental_Health_Resources`,
                                      `Company_Support_for_Remote_Work`
                                      
  --------------------------------------------------------------------------

**Dataset source:** \[(https://docs.google.com/spreadsheets/d/1by0ZGcOqcQKCCi5G_U7aiOPEnKeqNJLO/edit?gid=2078371336#gid=2078371336)\]

### Data quality and preparation

Initial checks covered record counts, column structure, duplicate
records, employee identifiers, category values and numeric ranges.

The analysis retained the dataset's recorded categories and used
employee counts and percentages to compare groups. Percentages are
useful because the number of employees in each work arrangement is not
identical.

**Category validation note:** The source data contains a `None` category
in `Mental_Health_Condition`. Confirm its meaning against the original
workbook and data documentation before interpreting it as either a
substantive response or a non-response. It should not be treated as
proof that an employee has no mental health condition.

A separate data-cleaning log and data dictionary should document the
checks, field definitions and any source-documentation discrepancies.

## Methodology

### 1. Microsoft Excel --- Initial exploration

Excel was used to inspect the dataset, understand its structure, review
category values and support initial data-quality checks.

### 2. SQL (MySQL) --- Data investigation

SQL was used to group employee records, count categories and calculate
percentages across relevant variables.

[View SQL Analysis Script](sql/remote_work_analysis.sql)

The analysis included:

-   Work arrangement and reported mental health condition.
-   Work arrangement and stress level.
-   Work arrangement and work-life balance.
-   Work arrangement and social connection.
-   Work arrangement and productivity change.
-   Stress level and productivity change.
-   Access to mental health resources and productivity change.
-   Company support ratings and productivity change.
-   Access to mental health resources and stress level.
-   Company support ratings and work-life balance.

### 3. Power BI --- Data visualisation

Power BI was used to build a two-page dashboard presenting the main
patterns in the dataset. The report uses employee counts, percentage
distributions, KPI cards and comparisons across employee groups. Ordinal
ratings are shown as distributions across rating levels rather than
being added together.

## Power BI Dashboard

The dashboard is organised into two pages.

### Page 1 --- The Big Picture

This page provides an overview of the employee sample, reported stress,
productivity changes and mental health response categories.

![Page 1 --- Dashboard overview](assets/dashboard-page-1-the-big-picture.png)

**Main elements:** - Total employees, high-stress employees and
productivity-decrease KPIs. - Employee distribution across remote,
hybrid and onsite arrangements. - Stress-level distribution by work
arrangement. - Overall distribution of reported productivity changes. -
Recorded mental health response categories.

### Page 2 --- Beyond Work Location

This page explores well-being and organisational support in more detail.

![Page 2 --- Well-being and organisational
support](assets/dashboard-page-2-beyond-work-location.png)

**Main elements:** - Work-life balance ratings by work arrangement. -
Social connection ratings by work arrangement. - Productivity changes
across company support ratings. - Stress-level distribution by access to
mental health resources. - Key insights and organisational
considerations.

**Interactive report:** \[(https://app.powerbi.com/view?r=eyJrIjoiYWVlNDFjYWYtMTU2NS00NTVmLWFiNjMtNjE4ZDk2MjJhMTZjIiwidCI6IjZmOTk4NzA1LTMzMGUtNDk4Yi1hZmEwLTJkN2ZjM2M3MTg2YSJ9)\]

## Key Findings

### 1. Mental health responses across work arrangements

The distribution of recorded mental health response categories is
relatively similar across remote, hybrid and onsite employees.

  Work arrangement     Anxiety   Burnout   Depression   None\*
  ------------------ --------- --------- ------------ --------
  Hybrid                 26.0%     24.3%        25.5%    24.3%
  Onsite                 24.9%     27.0%        25.2%    23.0%
  Remote                 25.8%     25.6%        24.1%    24.5%

Onsite employees have the highest proportion of burnout responses,
although the difference is modest.

*The meaning of the `None` category requires confirmation from the
original source data before it is interpreted.*

### 2. Stress and employee well-being

Stress distributions are broadly similar across work arrangements.
Remote employees have the highest share of high-stress responses
(34.4%), while onsite employees have the highest share of low-stress
responses (33.9%).

Work-life balance ratings are spread relatively evenly across the five
rating levels. No work arrangement consistently has the highest ratings.

Social connection ratings are also similar across work arrangements.
**Higher ratings indicate greater social connection**, not greater
isolation.

### 3. Productivity and well-being

Productivity patterns vary slightly across work arrangements, but no
arrangement shows a decisive advantage. Hybrid employees have the
highest proportion reporting decreased productivity (35.8%), while
remote employees have the highest proportion reporting increased
productivity (32.6%).

An additional comparison found that the low-stress group had the highest
proportion reporting decreased productivity (36.0%). This challenges a
simple assumption that lower reported stress must always correspond to
higher reported productivity.

Employees reporting access to mental health resources also had a higher
proportion reporting decreased productivity (36.5%) than employees
reporting no access (33.1%). This does not show that access reduces
productivity; the data does not establish why the groups differ or
whether resources were used or effective.

### 4. Organisational support

There was no consistent upward or downward pattern between company
support ratings and reported productivity changes.

Employees reporting access to mental health resources had a higher share
of high-stress responses (35.5%) than those reporting no access (32.0%).
Access alone does not tell us whether employees use the resources, how
frequently they use them or how effective they are.

## What Organisations Could Consider

Based on the patterns observed, organisations could consider:

1.  **Monitor employee well-being across all work arrangements.** Avoid
    assuming that one setup works best for everyone.
2.  **Evaluate mental health support beyond availability.** Consider
    whether resources are accessible, used and effective.
3.  **Gather employee feedback alongside productivity measures.** This
    can provide a fuller picture of the employee experience than
    productivity figures alone.

These are considerations informed by descriptive findings, not
interventions tested by this dataset.

## Limitations

-   **Association, not causation:** The analysis identifies patterns and
    relationships; it cannot establish that work arrangements or support
    resources cause the reported outcomes.
-   **Self-reported measures:** Well-being, stress and productivity
    responses may reflect individual perceptions.
-   **Category interpretation:** The meaning of the `None` category in
    `Mental_Health_Condition` must be verified before drawing
    conclusions from it.
-   **Context:** The analysis does not establish why employees report
    particular outcomes or whether available support is used or
    effective.
-   **Scope:** Findings describe this dataset and should not
    automatically be generalised to every organisation or workforce.

## Repository Structure

``` text
remote-work-wellbeing-analysis/
│
├── README.md
│
├── assets/
│   ├── header-banner.png
│   ├── dashboard-page-1-the-big-picture.png
│   ├── dashboard-page-2-beyond-work-location.png
│   ├── excel-work-preview.png		
│   └── data-dictionary-preview.png
│
├── excel/
│   └── remote-work-mental-health.xlsx
│
└── sql/
    └── remote_work_analysis.sql
```

## Project Files

| File | Description |
|---|---|
| [Data Dictionary](assets/data-dictionary-preview.png) | Dataset fields, data types and descriptions |
| [Excel Workbook & Data Quality Log](excel/remote-work-mental-health.xlsx) | Initial data-quality checks and documentation |
| [SQL Analysis Script](sql/remote_work_analysis.sql) | SQL queries used to investigate the research questions |

## Conclusion

This investigation began with a question about work arrangements, but
the findings point to a wider consideration: employee well-being and
productivity are not explained by work location alone.

The patterns across stress, work-life balance, social connection,
productivity and organisational support suggest that understanding the
employee experience requires more than comparing remote, hybrid and
onsite headcounts.

The data offers useful questions for organisations to explore --- while
also reminding us to be careful about what the numbers can and cannot
tell us.

------------------------------------------------------------------------

*Tools: Excel · SQL · Power BI*

