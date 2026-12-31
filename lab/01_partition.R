options(lab.show=TRUE)
# Experiment 1: partition 12 sorted sales prices into three bins.
x <- sort(c(5,10,11,13,15,35,50,55,72,92,204,215))
k <- 3
frequency <- split(x, rep(seq_len(k), each = length(x)/k))
breaks <- seq(min(x), max(x), length.out = k + 1)
width <- split(x, cut(x, breaks, include.lowest = TRUE, labels = FALSE))
set.seed(42)
fit <- kmeans(x, centers = k, nstart = 50)
clusters <- split(x, factor(match(fit$cluster, order(fit$centers)), levels = 1:k))
cat("Equal frequency\n"); print(frequency)
cat("\nEqual width boundaries\n"); print(breaks)
cat("\nEqual width bins\n"); print(width)
cat("\nK-means clusters (ordered by center)\n"); print(clusters)
cat("\nCenters\n"); print(sort(fit$centers))
png("results/01_partition.png", width=1200, height=850, res=130)
par(mfrow=c(3,1), mar=c(3,5,3,1))
entries <- list(frequency, width, clusters)
for (i in seq_along(entries)) {
  entry <- entries[[i]]
  plot(x, rep(seq_len(k), lengths(entry)), pch=19,
       col=rep(c("steelblue","darkorange","seagreen"), lengths(entry)),
       xlab="Sales price", ylab="Bin", yaxt="n", ylim=c(0.6,3.4),
       main=c("Equal frequency","Equal width","K-means")[i])
  axis(2, at=1:3, labels=1:3)
}
dev.off()
