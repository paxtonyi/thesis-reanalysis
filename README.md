# Bundling, branding and willingness to pay: thesis re-analysis in R

My undergraduate thesis at Waseda University tested whether people will pay more for a travel charger when it is bundled with a case, and when that bundle is presented as a branded travel kit. I first analyzed the data in a spreadsheet. This is a re-analysis in R.

## Design
157 participants, recruited mainly through Prolific. Each person saw one version:
- **A:** charger alone (n = 52)
- **B:** the same charger with a case, as a generic bundle (n = 55)
- **C:** the same charger and case, as a branded travel kit (n = 50)

## Results
| Comparison | Difference in average willingness to pay | p | p (Holm-adjusted) |
|---|---|---|---|
| Bundling (A vs B) | $6.30 | .125 | .251 |
| Branding (B vs C) | $4.57 | .260 | .260 |
| Both (A vs C) | $10.87 | .010 | .030 |

- People would pay about $11 more for the branded kit than for the charger alone.
- A few very high answers hid the bundling effect. Without the answers of $100 or more, bundling is significant (p = .003), so that result depends on how those answers are treated.
- The branded kit looked stronger among frequent travelers, but that difference was not significant (p = .145).

![Willingness to pay by condition](wtp_by_condition.png)

## Limitations
- The three versions ran as separate, otherwise identical studies, not one randomized study.
- I chose the travel-frequency cut-off after seeing the data, and the subgroups are small.

## How this was built
I finished the thesis and its original analysis well before I used AI on this project. For this re-analysis, I wrote the R script and used AI to check it for errors and to add two small checks.

## Files
- `analysis.R`: the analysis
- `results.txt`: the output
- `wtp_by_condition.png`: the figure

The survey responses are not included, because participants were told their answers would only be used in aggregate.
