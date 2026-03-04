# Load the library
install.packages("ggplot2")
install.packages("patchwork")
library(ggplot2)
library(patchwork)

data <- read.csv("UN11.csv")

# Q1 predictor is ppgdp, target is fertility

# Histograms
p1 <- ggplot(data, aes(x = ppgdp)) +
  geom_histogram(binwidth = 1000, fill = "skyblue", color = "black") +
  labs(x = "ppgdp", y = "Count")

p2 <- ggplot(data, aes(x = fertility)) +
  geom_histogram(binwidth = 1, fill = "salmon", color = "black") +
  labs(x = "fertility", y = "Count")
p1 + p2
# histograms match in shape, both are right skewed exponential distributions


# fitted line for normal case (chatgpt)
fit <- lm(fertility ~ ppgdp, data = data)
fertility_hat = coef(fit)[1] + coef(fit)[2] * ppgdp

ppgdp <- data$ppgdp
fertility <- data$fertility
ggplot(data = data.frame(ppgdp,fertility), aes(x = ppgdp, y = fertility)) +
  geom_point() + geom_smooth(method = "lm", se = FALSE) +  # adds LS fitted line
  labs(x = "ppgdp", y = "fertility")


# a simple linear regerssion would not work here because there is a clear exponential relationship between the two variables

log_ppgdp <- log(ppgdp)
log_fertility <- log(fertility)

# fitted line for log case
fit <- lm(log_fertility ~ log_ppgdp, data = data)
fertility_hat = coef(fit)[1] + coef(fit)[2] * ppgdp


ggplot(data = data.frame(log_ppgdp,log_fertility), aes(x = log_ppgdp, y = log_fertility)) +
  geom_point() + geom_smooth(method = "lm", se = FALSE) +  # adds LS fitted line
  labs(x = "ppgdp", y = "fertility")

# taking the log of both functions cancels out the exponencial relationship
# a simple linear regression line works much better here
