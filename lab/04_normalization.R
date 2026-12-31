# Experiment 4: four normalization methods.
x <- c(200,300,400,600,1000)
mu <- mean(x)
sd_population <- sqrt(mean((x-mu)^2))
mad_mean <- mean(abs(x-mu))
j <- floor(log10(max(abs(x)))) + 1
out <- data.frame(original=x, min_max=(x-min(x))/(max(x)-min(x)),
                  z_score=(x-mu)/sd_population,
                  mean_absolute_deviation=(x-mu)/mad_mean,
                  decimal_scaling=x/10^j)
cat("Mean:",mu," Population SD:",sd_population,
    " Mean absolute deviation:",mad_mean," Decimal exponent:",j,"\n")
print(round(out,4))
write.csv(out,"results/04_normalization.csv",row.names=FALSE)
