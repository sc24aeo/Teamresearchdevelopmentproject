data <- read_csv(
  "video_game_films.csv",
  show_col_types = FALSE
)


dim(data)
names(data)
head(data)


# Convert columns into appropriate data types

data <- data %>%
  mutate(
    `Release date` = mdy(`Release date`),
    `Rotten Tomatoes` = as.numeric(`Rotten Tomatoes`),
    Metacritic = as.numeric(Metacritic)
  )

# Check updated structure
str(data)

# Check dataset dimensions
dim(data)


# Missing values in each column
colSums(is.na(data))

# Total missing values
sum(is.na(data))

# Duplicate rows
sum(duplicated(data))




# Clean the Dataset
analysis_data <- data %>%
  filter(
    !is.na(`Rotten Tomatoes`),
    !is.na(Metacritic)
  )


analysis_data %>%
  select(Title, `Rotten Tomatoes`, Metacritic)



nrow(analysis_data)

# Perform Spearman Rank Correlation
film_correlation <- cor.test(
  analysis_data$`Rotten Tomatoes`,
  analysis_data$Metacritic,
  method = "spearman",
  alternative = "two.sided",
  exact = FALSE
)

print(film_correlation)


# Create the Main Scatter Plot
ggplot(analysis_data,
       aes(x = `Rotten Tomatoes`, y = Metacritic)) +
  geom_point(size = 3) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title = "Relationship Between Rotten Tomatoes and Metacritic Scores",
    x = "Rotten Tomatoes Score",
    y = "Metacritic Score"
  ) +
  theme_minimal()

# Create the Supplementary Histogram
ggplot(analysis_data, aes(x = `Rotten Tomatoes`)) +
  geom_histogram(
    binwidth = 10,
    fill = "steelblue",
    colour = "black"
  ) +
  labs(
    title = "Distribution of Rotten Tomatoes Scores",
    x = "Rotten Tomatoes Score",
    y = "Number of Films"
  ) +
  theme_minimal()

# Calculate Descriptive Statistics
score_summary <- analysis_data %>%
  summarise(
    RT_Mean = mean(`Rotten Tomatoes`),
    RT_Median = median(`Rotten Tomatoes`),
    RT_SD = sd(`Rotten Tomatoes`),
    RT_Min = min(`Rotten Tomatoes`),
    RT_Max = max(`Rotten Tomatoes`),
    
    MC_Mean = mean(Metacritic),
    MC_Median = median(Metacritic),
    MC_SD = sd(Metacritic),
    MC_Min = min(Metacritic),
    MC_Max = max(Metacritic)
  )

print(score_summary)

