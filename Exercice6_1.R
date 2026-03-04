#set.seed(1)

n <- 50
x <- rnorm(n)
y <- rnorm(n)

# usual LS (vertical residuals)
fit_yx <- lm(y ~ x)

# reverse LS (horizontal residuals)
fit_xy <- lm(x ~ y)

# convert x = a + b y  -->  y = A + B x
alpha <- coef(fit_xy)[1]
beta  <- coef(fit_xy)[2]

A <- -alpha / beta
B <-  1 / beta

# plot
plot(x, y,
     pch = 19,
     xlim = c(-3, 3),
     ylim = c(-3, 3),
     xlab = "x", ylab = "y",
     main = "Direct LS vs Reverse LS")

abline(fit_yx, col = "blue", lwd = 2)
abline(A, B, col = "red", lwd = 2)

legend("topleft",
       legend = c("min (y - yhat)^2", "min (x - xhat)^2"),
       col = c("blue", "red"),
       lwd = 2,
       cex = 0.7,
       bty = "n")

