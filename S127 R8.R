# Load necessary libraries
library(dplyr)
library(tidyr) # for replace_na()
# Read Sales dataset
sales_df <- read.csv("C:/Users/IT-30/Downloads/DATASETS/sales_data.csv", 
                     na.strings = c("", "NA"))

# Calculate average Unit_Price for replacement
avg_price <- mean(sales_df$Unit_Price, na.rm = TRUE)

# Replace missing values
clean_replace <- sales_df %>%
  replace_na(list(
    Product_Category = "Unknown",
    Discount = 0,
    Region = "Check Warehouse",
    Unit_Price = avg_price
  ))

print("--- Step 3: Data after replace_na() ---")
print(head(clean_replace, 6))

# Verify no NAs exist in the columns we cleaned
print("--- Remaining NAs after replacement ---")
print(colSums(is.na(clean_replace)))
