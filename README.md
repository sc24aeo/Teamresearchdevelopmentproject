# Rank Correlation Between Rotten Tomatoes and Metacritic Scores for Video-Game Films (1993–2021)

**Module:** 7COM1079  
**Institution:** University of Hertfordshire (Hatfield, 2025)  

## 👥 Group Members
* **Sudip Chaudhary** (`24084790`)
* **Malik Noor Ali** (`25041878`)
* **Budatha Pradeep** (`25050093`)
* **Varshitha Challagulla** (`25051004`)

---

## 📌 Project Overview
Review aggregation sites are essential for the film industry to have a sense of critical reception and film quality. Other platforms, however, have different scoring methods and weights. This project is an investigation of whether there is a statistically significant monotonic relationship between the scores of the video-game film adaptations from the years **1993 to 2021** and their scores on Rotten Tomatoes and Metacritic.

### Research Question (RQ)
> *Does there exist any statistically significant correlation between the Rotten Tomatoes and the Metacritic score from the movie version of a video game between 1993 and 2021?*

### Hypotheses
* **Null Hypothesis ($H_0$):** The correlation between Rotten Tomatoes scores and Metacritic scores for video-game films released between 1993 and 2021 is not statistically different from zero ($\rho = 0$).
* **Alternative Hypothesis ($H_1$):** There is a statistically significant correlation between Rotten Tomatoes and Metacritic scores for video-game films released between 1993 and 2021 ($\rho \neq 0$).
* **Significance Level:** $\alpha = 0.05$ (Two-tailed Spearman's Rank Correlation test).

---

## 📊 Dataset Description
* **Source File:** `video_game_films.csv`
* **Original Size:** 42 video-game adaptations (1993–2021) across 7 variables (`Title`, `Release date`, `Worldwide box office`, `Rotten Tomatoes`, `Metacritic`, `Distributor`, `Original game publisher`).
* **Data Cleaning:** Checked for duplicate records (0 found) and missing values. Four films lacked complete review scores on one or both platforms and were removed, resulting in a final analytical sample of **$n = 38$ complete films**.

---

## 📈 Key Findings & Statistical Output

### 1. Descriptive Statistics ($n = 38$)
| Statistic | Rotten Tomatoes | Metacritic |
| :--- | :---: | :---: |
| **Mean** | 26.8 | 35.0 |
| **Median** | 23.5 | 35.0 |
| **Standard Deviation** | 20.0 | 13.4 |
| **Minimum** | 1 | 9 |
| **Maximum** | 85 | 66 |

### 2. Spearman's Rank Correlation Test
* **Spearman's $\rho$ (rho):** `0.8933188`
* **$S$-statistic:** `974.96`
* **$p$-value:** $4.598 \times 10^{-14}$

### Conclusion
Since the $p$-value ($4.598 \times 10^{-14}$) is well below the significance threshold of $\alpha = 0.05$, **we reject the null hypothesis ($H_0$)**. The rank correlation of Rotten Tomatoes vs. Metacritic scores for video-game films is very strong, and statistically significant (about 0.893). Metacritic gives an average numerical rating of about two points higher than Rotten Tomatoes, but their ratings of the relative critical reception of video-game adaptations are always consistent.
---

## 🗂️ Repository Structure
*(Note: Update filenames below if your local script or image filenames differ)*
```text
├── README.md                     # Project documentation and summary of findings
├── video_game_films.csv          # Raw dataset (42 video-game films, 1993–2021)
├── analysis_script.R             # R script for data cleaning, statistical testing, and plotting
├── 7COM1079_Final_Report.docx    # Final submitted group report
└── plots/                        # Generated visualisations (Scatter plot & Histogram)
```

---

## 🚀 How to Reproduce the Analysis

### Prerequisites
Ensure you have **R** (version 4.0+) and **RStudio** installed, along with the `tidyverse` package:
```r
install.packages("tidyverse")
```

### Running the Script
1. Clone this repository to your local machine:
   ```bash
   git clone <your-repository-url>
   cd <your-repository-folder>
   ```
2. Open the R script in RStudio and ensure your working directory is set to the repository root (where `video_game_films.csv` is located).
3. Run the script to reproduce:
   * Data inspection and NA filtering ($42 \rightarrow 38$ observations).
   * Summary statistics table.
   * Two-tailed Spearman's rank correlation test (`cor.test(..., method = "spearman")`).
   * **Figure 1:** Scatter plot of Rotten Tomatoes vs. Metacritic scores with a linear trend line.
   * **Figure 2:** Histogram showing the distribution of Rotten Tomatoes scores (`binwidth = 10`).

---

## 📚 References
* Allman, S. and Medeiros, J.L. (2002) ‘Rotten Tomatoes and Chill? MRAs and Their Impact on Decision-Making’, *The iJournal*, 6(1), pp. 1–18. https://doi.org/10.33137/ijournal.v6i1.35269
* Kyle Day, J.-M.K. (2023) ‘Investigating polarisation in critic and audience review scores via analysis of extremes, medians, averages, and correlations’. https://doi.org/10.1504/IJEWE.2023.132409
* Perano, M. et al. (2021) ‘Professional reviews as service: A mix method approach to assess the value of recommender systems in the entertainment industry’, *Technological Forecasting and Social Change*, 169, p. 120800. https://doi.org/10.1016/j.techfore.2021.120800
* Sweigart, A. (2018) *Impact of Review Aggregators on Opening Weekend Box Office*.
