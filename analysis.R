# VOYAT travel-kit pricing experiment
# Thesis: "From Commodity to Premium Kit" (Waseda University, 2026)

# ---- 1. Load the data ----
d <- read.csv("voyat_clean.csv", encoding = "UTF-8")
nrow(d)              # number of responses
colSums(is.na(d))    # missing answers per column (should all be 0)

# ---- 2. Build the scores ----
# Each score is the average of its survey questions.
d$premium  <- rowMeans(d[, c("p1", "p2", "p3")])
d$quality  <- rowMeans(d[, c("q1", "q2")])
d$purchase <- rowMeans(d[, c("b1", "b2")])

# Premium-ness may overlap with quality, so I check how closely they move together.
cor(d$premium, d$quality)

# ---- 3. Compare the averages ----
aggregate(cbind(premium, quality, purchase, wtp) ~ cond, data = d, FUN = mean)
aggregate(wtp ~ cond, data = d, FUN = median)

# ---- 4. Main test: willingness to pay (WTP) ----
# I included B to separate bundling from branding.
# C adds a logo, a brand story and the values behind it, so B vs C tests the
# branding as a package, not any single element.
A <- d$wtp[d$cond == "A"]   # charger only
B <- d$wtp[d$cond == "B"]   # generic bundle
C <- d$wtp[d$cond == "C"]   # branded kit

bundling <- t.test(B, A, var.equal = TRUE)
branding <- t.test(C, B, var.equal = TRUE)
both     <- t.test(C, A, var.equal = TRUE)
bundling
branding
both

# I ran three tests, so I adjust the p-values to reduce false positives.
p.adjust(c(bundling = bundling$p.value,
           branding = branding$p.value,
           both     = both$p.value), method = "holm")

# ---- 5. Do a few very high answers change the bundling or branding result? ----
t.test(B[B < 100], A[A < 100], var.equal = TRUE)
t.test(C[C < 100], B[B < 100], var.equal = TRUE)

# ---- 6. Exploratory: travel frequency ----
# I chose the 3+ trips cut-off after seeing the data, so this is only an idea
# to test again, not a finding.
d$frequent <- grepl("^3|^5", d$travel)   # TRUE = 3 or more trips a year
table(d$travel, d$frequent)              # check the grouping
aggregate(wtp ~ cond + frequent, data = d, FUN = mean)

without_interaction <- lm(wtp ~ cond + frequent, data = d)
with_interaction    <- lm(wtp ~ cond * frequent, data = d)
anova(without_interaction, with_interaction)
summary(with_interaction)

# ---- 7. Figure ----
boxplot(wtp ~ cond, data = d,
        names = c("Charger only", "Generic bundle", "Branded kit"),
        xlab = "", ylab = "Willingness to pay (USD)",
        main = "Willingness to pay by condition")
