source("diabetes_helpers.R")
d <- load_diabetes()
# Use the same complete-case sample for both models for comparison.
d <- d[complete.cases(d[,c("Outcome","Age","BMI","Glucose","BloodPressure")]), ]
simple <- lm(Outcome ~ Age, data=d)
multiple <- lm(Outcome ~ Age + BMI + Glucose + BloodPressure, data=d)
logistic <- glm(Outcome ~ Age + BMI + Glucose + BloodPressure,
                data=d, family=binomial())
cat("Complete cases:",nrow(d),"of",nrow(load_diabetes()),"\n")
cat("\nSimple linear probability model\n"); print(summary(simple))
cat("\nMultiple linear probability model\n"); print(summary(multiple))
cat("\nSupplementary logistic regression (binary outcome)\n"); print(summary(logistic))
write.csv(data.frame(term=rownames(coef(summary(multiple))),
                     coef(summary(multiple)),row.names=NULL),
          "results/06_multiple_coefficients.csv",row.names=FALSE)
png("results/06_regression.png",width=1450,height=650,res=130)
par(mfrow=c(1,2),mar=c(5,4,4,1))
plot(d$Age,jitter(d$Outcome,amount=.035),pch=19,col=adjustcolor("steelblue",.35),
     xlab="Age (years)",ylab="Outcome (0 or 1)",main="Simple linear regression")
abline(simple,col="firebrick",lwd=2)
plot(d$Age,predict(simple),type="n",ylim=c(0,1),xlab="Age (years)",
     ylab="Predicted probability",main="Logistic model at median covariates")
grid()
new <- data.frame(Age=seq(min(d$Age),max(d$Age),length.out=100),
                  BMI=median(d$BMI),Glucose=median(d$Glucose),
                  BloodPressure=median(d$BloodPressure))
lines(new$Age,predict(logistic,newdata=new,type="response"),col="firebrick",lwd=2)
dev.off()
