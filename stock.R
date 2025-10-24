options(repos = c(CRAN = "https://cloud.r-project.org/"))
# install.packages("RcppArmadillo", type = "binary")
# install.packages(c("cli", "rlang"))
# install.packages("tidyquant", dependencies = TRUE, type = "binary")
library(tidyquant)
library(dplyr)
library(lubridate)

# 1. Define time frame
start_date <- today() - years(2)
end_date   <- today()

# 2. Get current S&P 500 constituents and *current* weights
# Note: This is the source of survivorship bias.
sp500_current_list <- tq_index("SP500")

# 3. Get historical prices for *current* constituents
# This is a large download and will take time.
sp500_prices <- tq_get(sp500_current_list$symbol,
                       get  = "stock.prices",
                       from = start_date,
                       to   = end_date)

# 4. Get historical price for the S&P 500 index itself (e.g., SPY ETF)
spy_prices <- tq_get("SPY",
                     get  = "stock.prices",
                     from = start_date,
                     to   = end_date)

# 5. Get annual prices (year-end adjusted close)
sp500_annual_prices <- sp500_prices %>%
  mutate(year = year(date)) %>%
  group_by(symbol, year) %>%
  summarise(adjusted_close = last(adjusted), .groups = "drop")

spy_annual_prices <- spy_prices %>%
  mutate(year = year(date)) %>%
  group_by(symbol, year) %>%
  summarise(adjusted_close = last(adjusted), .groups = "drop")

# 6. Combine annual prices with *current* weights
# This is the requested table, but again, uses *current* weights.
final_data <- sp500_annual_prices %>%
  left_join(
    sp500_current_list %>% select(symbol, weight, sector),
    by = "symbol"
  )

print(head(final_data))
print(head(spy_annual_prices))