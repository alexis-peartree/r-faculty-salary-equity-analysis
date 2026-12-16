# Faculty Salary Equity Analysis | R, ANOVA & OLS Regression

**R · Exploratory Data Analysis · Statistical Inference · Regression · Quarto**

## Executive summary

This project explores whether the observed salary difference between male and female faculty at one U.S. college persists after accounting for **years since PhD**. Using a published sample of **397 faculty records**, I compared group-level salary summaries, tested an unadjusted difference in means with ANOVA, and compared two nested OLS models. The purpose is to demonstrate how adding a relevant explanatory variable changes interpretation, not to claim a causal finding or a production-ready pay-equity audit.

## 📊 Exploratory Data Analysis | Salary, Gender & Experience
This correlation matrix, developed using R's GGally package, explores relationships between faculty salaries, gender, and years since PhD.
<img width="827" height="647" alt="ggpairs Data Analysis - Salary x Gender x Experience" src="https://github.com/user-attachments/assets/49697973-40d4-4dbe-8fdf-aaf560f99c9f" />


Insights:

- Salary Distribution: Male faculty exhibit higher median salaries and greater representation among the highest earners.
- Experience and Compensation: Salary and years since PhD demonstrate a statistically significant positive correlation (r = 0.419, p < 0.001).
- Gender Representation: Male faculty substantially outnumber female faculty within the dataset.
- Experience Differences: Male faculty generally exhibit longer periods since earning their PhDs, suggesting that experience may contribute to observed salary differences.

**Business Insight:** The analysis identifies an observable salary disparity between male and female faculty. However, differences in experience and workforce composition highlight the importance of controlling for additional variables before attributing salary differences to gender.
These findings establish the foundation for subsequent ANOVA testing and multivariate regression analysis.

## Key findings

| Measure | Finding |
| --- | --- |
| Observations | 397 (358 male, 39 female) |
| Mean salary | Male ~$115,090; female ~$101,002 |
| Median salary | Male $108,043; female $103,750 |
| Unadjusted group difference | ~$14,088; ANOVA p ≈ 0.00567 |
| Model 1: `salary ~ sex` | Male coefficient ~$14,088 (p ≈ 0.00567); R² ≈ 0.0192 |
| Model 2: `salary ~ sex + yrs.since.phd` | Male coefficient ~$7,924 (p ≈ 0.0915); R² ≈ 0.1817 |
| Improvement from adding experience | Nested-model F ≈ 78.23; p < 2.2 × 10⁻¹⁶ |

**Interpretation:** Recorded sex is associated with salaries in the unadjusted data. After including years since PhD, the estimated coefficient decreases and is not statistically distinguishable from zero at the 5% level. That does **not** demonstrate no pay gap or prove that the remaining association has a causal interpretation.


## Skills demonstrated

- Descriptive summaries and grouped means/medians in R
- Multivariable exploratory visualization using `GGally::ggpairs()`
- ANOVA hypothesis testing
- Simple and multiple ordinary least squares regression (`lm()`)
- Nested model comparison and interpretation of coefficients, p-values, and R²
- Reproducible analytical storytelling with Quarto

## Repository contents

| File | Why it is here |
| --- | --- |
| `salary_equity_analysis.R` | Standalone, executable R analysis |
| `salary_equity_analysis.qmd` | Reproducible analytical narrative with charts and findings |
| `README.md` | Recruiter-facing project overview |

**No CSV download is required.** The `Salaries` data are distributed through the `carData` R package.

## Reproduce the analysis

1. In RStudio, install the packages **carData**, **psych**, and **GGally** if not already installed.
2. Open `salary_equity_analysis.R` and run it for the console output and visualization.
3. Open `salary_equity_analysis.qmd` and choose **Render** to generate the HTML report with code, graphics, and interpretations.

This portfolio adaptation was prepared from my January 2026 coursework. Please execute and verify it locally before treating it as a tested build.

## Scope and responsible interpretation

The data represent **2008–09 nine-month faculty salaries at one U.S. college**, not a random sample of current employers. The recorded sex groups are unequal in size. The models omit factors such as academic rank, discipline, and years of service. Results show **associations**, not evidence sufficient to prove or disprove discrimination; non-significance is not evidence of equality. R² values are **in-sample**, without out-of-sample validation.

## Data attribution

`Salaries` is available in the **carData** package and documented in Fox and Weisberg, *An R Companion to Applied Regression* (2019). See [Salaries dataset documentation](https://rdrr.io/cran/carData/man/Salaries.html).

**Author:** Alexis Peartree
