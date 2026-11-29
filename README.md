# Prime Users Snapshot (SQL + Excel + Power BI)

![Dashboard](images/dashboard.png)

My first data analysis project. I used SQL, Excel and Power BI to look at who uses what on a
streaming service. **The data is simulated, so the results are for practice, not about real customers.**

## 1. Business problem
A streaming service wants to know more about its users. I tried to answer three questions:
1. Do younger users use smartphones more?
2. Do people who use the service more often have auto-renew switched on more often?
3. What are the favourite genres of men and women?

## 2. The data
- 2,500 users, one row per user.
- Sign-ups from 1 Jan 2024 to 14 Apr 2024. I used 14 Apr 2024 as the "today" date to work out ages.
- Main columns: age, gender, subscription plan, renewal status (Auto-renew or Manual), how often
  they use the service, device, favourite genre.
- The data is simulated (for example, the emails are fake and the ages only go from 18 to 65).

## 3. Tools and what I used each for
| Tool | What I did |
|---|---|
| PostgreSQL (pgAdmin) | Loaded the data, checked it, made a clean view, answered the 3 questions |
| Excel | Built PivotTables to double-check the SQL answers |
| Power BI | Built a one-page dashboard |

## 4. How I did it, step by step
1. **Loaded the data.** I copied the raw sheet to a new Excel file, changed the dates to `yyyy-mm-dd`,
   saved it as CSV and imported it into a PostgreSQL table (`sql/01_create_table.sql`).
   Result: 2,500 rows.
2. **Checked the data** (`sql/02_check_data.sql`). I looked for duplicate user IDs and missing values.
   I found none.
3. **Cleaned the data** (`sql/03_clean_view.sql`). I made a view called `vw_prime_users`:
   - worked out each user's age on 14 Apr 2024 from their date of birth
   - grouped ages into 4 labelled groups: Young Adults (18-29), Adults (30-44),
     Mature Adults (45-59), Seniors (60+)
   - left out personal columns (name, email, username, location, payment information)
4. **Answered the questions** (`sql/04_analysis.sql`). For each question I calculated a
   percentage, not just a count, so groups of different sizes can be compared fairly.
5. **Double-checked in Excel.** I exported the view as `clean_users.csv`, built PivotTables
   (% of row total) and confirmed the numbers match SQL.
6. **Built the dashboard in Power BI.** I loaded the clean data, sorted the age groups in the right
   order and made three measures (User Count, Auto-renew %, Smartphone %). Then I built
   3 cards, 3 charts and a gender slicer.

   ## Cleaning step in SQL
I made one clean view, `vw_prime_users`, and used it for all my analysis.

```sql
CREATE VIEW vw_prime_users AS
WITH base AS (
    SELECT *,
           DATE_PART('year', AGE(DATE '2024-04-14', date_of_birth))::INT AS age
    FROM prime_users_raw
)
SELECT user_id, gender, age,
       CASE WHEN age < 30 THEN 'Young Adults (18-29)'
            WHEN age < 45 THEN 'Adults (30-44)'
            WHEN age < 60 THEN 'Mature Adults (45-59)'
            ELSE 'Seniors (60+)' END AS age_band,
       CASE WHEN age < 30 THEN 1
            WHEN age < 45 THEN 2
            WHEN age < 60 THEN 3 ELSE 4 END AS age_band_order,
       subscription_plan, renewal_status, usage_frequency,
       devices_used, favorite_genres, feedback_rating
FROM base;
```

What it does, in plain words:
| Part of the code | What it does |
|---|---|
| `AGE(DATE '2024-04-14', date_of_birth)` | Works out each user's age on 14 Apr 2024, the last sign-up date. I used a fixed date so the ages never change. |
| `CASE WHEN age < 30 ...` | Puts each user into one of 4 age groups with a clear label. |
| `age_band_order` | A number from 1 to 4 so Power BI shows the age groups in the right order, not A to Z. |
| The `SELECT` list | Keeps only the columns I need. Name, email, username, location and payment information are left out on purpose. |

## 5. Findings
| Question | Result |
|---|---|
| Do younger users use smartphones more? | **Yes.** Smartphone use: 40.7% (18-29), 35.2% (30-44), 29.7% (45-59), 0% (60+, only 98 users). Under 30: 40.7%, 30 and over: 31.1%. |
| Does using the service more often mean more auto-renew? | **No clear link.** Frequent 51.6%, Regular 51.0%, Occasional 50.5%. The gaps are very small, so they could be chance. |
| Do men and women prefer different genres? | **Very similar.** Top genre is Drama for women (16.8%) and Horror for men (16.1%), but every genre is close. |

## 6. Recommendations
1. **Put mobile first for users under 30.** They use smartphones more. Improve app speed and
   navigation and offer mobile deals. Keep TV and tablet working well too, because 59% of
   under-30s use those.
2. **Do not target renewal campaigns by how often people use the service.** The data shows no link.
   Instead, run a small test: show an auto-renew prompt to half of new users and compare.
3. **Use the same content approach for men and women.** Recommend content from what each person watches.
4. **Collect better data** (renewal history, cancellation dates, price, watch time) to study renewals properly.

## 7. Limits
- The data is simulated, so the results do not describe real customers.
- "Renewal Status" shows a setting (auto or manual), not whether someone actually renewed.
- There is no revenue or cancellation data, so I could not study churn.
- I found patterns, not causes.
- I did not run statistical tests. The small gaps in finding 2 are described as "probably chance"
  because they are only 1 to 2 points.

## 8. What I learned
- Use percentages, not counts, to compare groups.
- Check your data before analysing it.
- Do the same calculation in two tools to catch mistakes.
- A result of "no difference" is still a useful result.

## 9. Files in this project
- `sql/` the 4 SQL scripts, run in order
- `excel/` the workbook with PivotTables
- `powerbi/` the dashboard file and a PDF
- `images/` screenshots

## 10. How to run it yourself
1. Create a PostgreSQL database and run `sql/01_create_table.sql`.
2. Import your CSV into `prime_users_raw` (the dataset is not included).
3. Run `sql/02`, `03` and `04` in order.
4. Open the Excel and Power BI files.
