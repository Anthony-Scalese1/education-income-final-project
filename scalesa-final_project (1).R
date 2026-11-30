#Load the readr
library(readr)

#Load data.csv from the working directory
data <- read_delim("data.csv")

#Run the three checks
dim(data)
names(data)
summary(data)

#Descriptive statistics for table one

#for first quantitative variable: income
summary(data$mean_income)
mean(data$mean_income)
sd(data$mean_income)
min(data$mean_income)
max(data$mean_income)

#for second quantitative variable: pct_bachelors
summary(data$pct_bachelors)
mean(data$pct_bachelors)
sd(data$pct_bachelors)
min(data$pct_bachelors)
max(data$pct_bachelors)

#Linear Regression
linear_relationship <- lm(mean_income ~ pct_bachelors, data = data)
summary(linear_relationship)
