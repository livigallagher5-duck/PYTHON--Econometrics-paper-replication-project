
#install.packages(c("ggplot2","haven","survminer","survival"))
library(ggplot2)
library(haven)
library("survminer")
require("survival")

MFPS_PNAS_SURVIVAL_DATA <- read_dta("MFPS_PNAS_SURVIVAL_DATA.dta")
#View(MFPS_PNAS_SURVIVAL_DATA)

fit <- survfit(Surv(month_next_preg,event_next_preg_24) ~ treatment, data = MFPS_PNAS_SURVIVAL_DATA)
ggsurvplot(fit, data = MFPS_PNAS_SURVIVAL_DATA, pval = TRUE)


###K-M PLOT
ggsurvplot(
  fit, 
  data = MFPS_PNAS_SURVIVAL_DATA, 
  censor=FALSE,
  conf.int = TRUE,
  risk.table = "nrisk_cumevents",
  risk.table.col = "strata",# Risk table color by groups
  risk.table.height = 0.3, # Useful to change when you have multiple groups
  break.time.by = 4,   
  ylim = c(0.85, 1),
  xlab = "Months since index birthdate",
  ylab = "Probability",
  legend.labs = 
    c("Control", "Treated"),
  pval = TRUE
)

###OUTPUT FIGURE INTO RESULTS
dev.print(pdf, 'Results/FIGURE2.pdf')
