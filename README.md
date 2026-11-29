# CloudDesk – Mini Project 2

## 1. Project Overview

This project builds a layered dbt ELT pipeline for CloudDesk, a B2B SaaS company. The pipeline transforms raw operational data into cleaned, tested, and business-ready data models for customer support analysis and subscription history tracking.

The project uses dbt Core 1.9.0, Neon PostgreSQL, and Visual Studio Code.

## 2. Data Sources

| Source Table | Description | Raw Records |
|---|---|---:|
| accounts | Business account information | 60 |
| subscriptions | Customer subscriptions and recurring revenue | 70 |
| users | User information and account associations | 301 |
| tickets | Customer support tickets | 600 |

All raw source tables are stored in the public schema. Transformed models are stored in the analytics schema.

## 3. Project Architecture

### Staging Layer

- `stg_accounts`: Cleans business account information and handles missing industry values.
- `stg_subscriptions`: Standardizes subscription data, revenue, and timestamps.
- `stg_users`: Prepares user records and converts data types.
- `stg_tickets`: Standardizes ticket information and handles missing timestamps.

All staging models reference raw tables using the dbt `source()` function.

### Intermediate Layer

- `int_ticket_details`: Joins support tickets with business accounts using account_id. A LEFT JOIN preserves all ticket records.

### Marts Layer

- `dim_account`: One row per business account, containing descriptive customer attributes.
- `fct_tickets`: One row per support ticket, containing ticket counts, closure indicators, and resolution hours.

Staging and intermediate models are materialized as views. Fact and dimension models are materialized as tables. All downstream models use the dbt `ref()` function.

## 4. Data Cleaning Decisions

- Remove unnecessary leading and trailing spaces.
- Standardize subscription status, ticket status, and ticket priority.
- Convert identifiers, dates, timestamps, and monetary values into appropriate data types.
- Replace missing industry values with Unknown without assuming an industry.
- Convert empty ticket timestamps into NULL before type casting.
- Preserve missing closing timestamps because some tickets have not been closed.

## 5. Snapshot Strategy

The `subscription_snapshot` uses a timestamp-based Slowly Changing Dimension Type 2 strategy.

- Unique key: subscription_id
- Strategy: timestamp
- Updated timestamp: updated_at

This snapshot preserves historical subscription versions when changes are detected, supporting the analysis of subscription plans, seats, and monthly recurring revenue over time.

The initial snapshot records the current state. Historical versions are created when subsequent changes are detected.

## 6. Data Quality Tests

| Test | Target | Business Impact of Failure |
|---|---|---|
| Unique | Account ID | Duplicate accounts could multiply ticket records during joins. |
| Not null | Account ID | Missing identifiers could prevent account-level analysis. |
| Unique | Ticket ID | Duplicate tickets could inflate reported support volume. |
| Not null | Ticket ID | Missing identifiers would prevent individual ticket tracking. |
| Accepted values | Ticket status | Invalid statuses could distort operational KPIs. |
| Relationships | Ticket account ID | Invalid references could prevent tickets from being assigned to the correct customers. |
| Unique | Subscription ID | Duplicate identifiers could compromise historical subscription tracking. |
| Not null | Subscription updated_at | Missing timestamps could prevent reliable change detection. |
| Custom SQL | Ticket dates | Negative resolution durations could distort customer support performance metrics. |

The custom SQL test identifies tickets whose closing timestamps occur before their opening timestamps.

Detailed test annotations are included alongside the test definitions.

## 7. How to Run

Install the required dependencies:

```bash
pip install dbt-core==1.9.0 dbt-postgres==1.9.0
```

Configure a local profiles.yml file with PostgreSQL connection details.

Run the project:

```bash
dbt debug
dbt run
dbt snapshot
dbt test
```

Generate documentation and view the lineage graph:

```bash
dbt docs generate
dbt docs serve
```

Database credentials and generated files are excluded from version control.

## 8. Business Applications

The resulting data marts support:

- Customer support volume analysis
- Average ticket resolution time
- Customer support performance by industry and region
- Historical subscription and revenue analysis

The project demonstrates a reproducible ELT workflow with layered transformations, automated data quality testing, documentation, and historical change tracking.