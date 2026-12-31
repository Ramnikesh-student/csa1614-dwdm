source("diabetes_helpers.R")
d <- load_diabetes()
bp <- d[!is.na(d$BloodPressure), ]
bp$AgeGroup <- cut(bp$Age, breaks=c(20,30,40,50,60,Inf), right=FALSE,
                   labels=c("20-29","30-39","40-49","50-59","60+"))
counts <- table(bp$AgeGroup, factor(bp$Outcome, levels=0:1,
                                  labels=c("No diabetes","Diabetes")))
mean_bp <- tapply(bp$BloodPressure, bp$AgeGroup, mean)
cat("Counts by age group and diabetes outcome, with recorded BP:\n")
print(counts)
cat("Mean blood pressure by age group:\n"); print(mean_bp)
write.csv(as.data.frame.matrix(counts),"results/05_age_counts.csv")
png("results/05_diabetes_plots.png", width=1500,height=650,res=130)
par(mfrow=c(1,2),mar=c(5,4,4,1))
plot(bp$Age,bp$BloodPressure, pch=19,
     col=ifelse(bp$Outcome==1,adjustcolor("firebrick",.45),adjustcolor("steelblue",.4)),
     xlab="Age (years)",ylab="Blood pressure (mm Hg)",main="Blood pressure vs age")
legend("topright",c("No diabetes","Diabetes"),col=c("steelblue","firebrick"),pch=19,bty="n")
barplot(mean_bp,col="steelblue",ylim=c(0,max(mean_bp)*1.15),
        xlab="Age group",ylab="Mean blood pressure (mm Hg)",main="Blood pressure by age group")
dev.off()
