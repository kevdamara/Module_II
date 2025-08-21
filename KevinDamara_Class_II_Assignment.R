setwd("~/Desktop/Bioinformatics/ModuleII")  
if (!dir.exists("raw_data")) dir.create("raw_data")
metadata <- read.csv("raw_data/metadata.csv")
head(metadata)
str(metadata)
summary(metadata)
metadata$height_m <- ifelse(metadata$height == "Tall", 1.80,
                            ifelse(metadata$height == "Medium", 1.65, 1.50))
metadata$bmi <- metadata$weight / (metadata$height_m^2)
metadata$bmi_status <- ifelse(metadata$bmi < 18.5, "Underweight",
                              ifelse(metadata$bmi < 25, "Normal",
                                     ifelse(metadata$bmi < 30, "Overweight", "Obese")))
head(metadata)
table(metadata$bmi_status)
library(ggplot2)

ggplot(metadata, aes(x = bmi, fill = bmi_status)) +
  geom_histogram(bins = 10, color = "black") +
  theme_minimal() +
  labs(title = "BMI Distribution", x = "BMI", y = "Count")
install.packages("ggplot2")
library(ggplot2)
ggplot(metadata, aes(x = bmi, fill = bmi_status)) +
  geom_histogram(bins = 10, color = "black") +
  theme_minimal() +
  labs(title = "BMI Distribution", x = "BMI", y = "Count")
summary_stats <- metadata %>%
  group_by(bmi_status) %>%
  summarise(
    count = n(),
    avg_bmi = mean(bmi, na.rm = TRUE),
    avg_age = mean(age, na.rm = TRUE)
  )

print(summary_stats)
# Load dplyr (part of tidyverse) for summarising
library(dplyr)

# Summary statistics of BMI
summary_stats <- metadata %>%
  group_by(bmi_status) %>%
  summarise(
    count = n(),
    avg_bmi = mean(bmi, na.rm = TRUE),
    avg_age = mean(age, na.rm = TRUE)
  )

# Print the results
print(summary_stats)
library(dplyr)
summary_stats <- metadata %>%
  group_by(bmi_status) %>%
  summarise(
    count = n(),
    avg_bmi = mean(bmi, na.rm = TRUE),
    avg_age = mean(age, na.rm = TRUE)
  )
print(summary_stats)
save.image(file = "KevinDamara_Class_II_Assignment.RData")
