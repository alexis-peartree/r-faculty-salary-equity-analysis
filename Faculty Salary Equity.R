# Faculty Salary Equity Analysis | Alexis Peartree
# Educational exploratory analysis using the publicly packaged carData::Salaries dataset.
# Install once if needed: install.packages(c("carData", "psych", "GGally"))

required <- c("carData", "psych", "GGally")
missing <- required[!vapply(required, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing)) stop("Install missing packages: ", paste(missing, collapse = ", "))

data("Salaries", package = "carData")
stopifnot(nrow(Salaries) == 397, all(c("salary", "sex", "yrs.since.phd") %in% names(Salaries)))

# Descriptive statistics
print(head(Salaries))
print(summary(Salaries))
print(psych::describe(Salaries))
median_salary <- aggregate(salary ~ sex, data = Salaries, FUN = median)
mean_salary <- aggregate(salary ~ sex, data = Salaries, FUN = mean)
print(median_salary)
print(mean_salary)
print(table(Salaries$sex))

# Correlation and distributions (interactive plotting device)
exploration <- data.frame(Salary = Salaries$salary,
                          Gender = Salaries$sex,
                          YearsSincePhD = Salaries$yrs.since.phd)
print(GGally::ggpairs(exploration, upper = list(combo = "box")))

# Unadjusted between-group comparison
print(summary(aov(salary ~ sex, data = Salaries)))

# Nested OLS models and added-experience model comparison
model_1 <- lm(salary ~ sex, data = Salaries)
model_2 <- lm(salary ~ sex + yrs.since.phd, data = Salaries)
print(summary(model_1))
print(summary(model_2))
print(anova(model_1, model_2))

# In-sample R-squared measures model fit, not out-of-sample predictive accuracy.
# Associations do not establish discrimination or causation; rank, discipline,
# service, and other potential confounders are not adjusted for here.
