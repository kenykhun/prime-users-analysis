## 1. Business problem
[Imagine you are the analyst at a streaming service.] The team wants to (a) put mobile effort
where it pays off and (b) raise the share of subscribers who have auto-renew on.
Which user groups should it focus on?

## 2. Questions and hypotheses
Keep the hypotheses from your first version. Do not add new ones after you see results.
- H1a: Users who use the service more often are more likely to have auto-renew on.
- H1b: Users with higher engagement are more likely to have auto-renew on.
- H2: Younger users use smartphones more than older users.
- H3: Men and women prefer different genres.
Anything tested later is labelled "exploratory".

## 3. Metrics
- Auto-renew rate = users with Renewal Status "Auto-renew" ÷ users in the group
- Smartphone share = users whose Devices Used is "Smartphone" ÷ users in the group
- Age = whole years on 14 Apr 2024 (the last sign-up date in the data)

## 4. Decision rule (written before looking at results)
A difference is "worth acting on" only if all three are true:
p < 0.0125 (0.05 ÷ 4 planned tests), the gap is bigger than the margin of error, Cramér's V ≥ 0.10.
Otherwise: "no evidence of a difference" or "detectable but too small to act on".

## 5. Data and limits
Simulated data. 2,500 users, one row each, sign-ups 1 Jan – 14 Apr 2024.
"Renewal Status" is a setting (auto vs manual), not proof that someone renewed.
No revenue, cancellation or renewal history, so no churn or retention analysis.
Correlation only, not cause.

## 6. Audience
A product/marketing manager choosing where to spend effort next quarter.
