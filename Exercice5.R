
# --- First dataset: 10 points + extreme X outlier ---
x1 <- c(rnorm(10, mean=0, sd=0.1), 2)   # last point is extreme relative to tight cluster
y1 <- 2 + 0.5 * x1 + rnorm(11, 0, 0.1)

# --- Second dataset: 11 points from tight normal ---
x2 <- rnorm(11, mean=0, sd=0.1)
y2 <- 2 + 0.5 * x2 + rnorm(11, 0, 0.1)

# --- Side-by-side plots with same scale ---
par(mfrow=c(1,2))

plot(x1, y1, pch=19, col="blue", main="10 pts + 1 extreme X",
     xlim=c(0,2), ylim=c(0,5))
abline(lm(y1 ~ x1), col="red", lwd=2)

plot(x2, y2, pch=19, col="green", main="11 points normal",
     xlim=c(0,2), ylim=c(0,5))
abline(lm(y2 ~ x2), col="red", lwd=2)
