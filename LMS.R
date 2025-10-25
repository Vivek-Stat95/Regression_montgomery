#install.packages("ISLR")  # Install if not already installed
#install.packages("patchwork")
library(ISLR)
advertising <- read.csv('https://www.statlearning.com/s/Advertising.csv')
summary(advertising)
par(mfrow=c(1,3))

plot(advertising$TV, advertising$sales,xlab="TV", ylab="Sales", col='red')
abline(lm(advertising$sales ~ advertising$TV), col = "blue")

plot(advertising$radio, advertising$sales,xlab="Radio", ylab="Sales", col='red')
abline(lm(advertising$sales ~ advertising$radio), col = "blue")

plot(advertising$newspaper, advertising$sales,xlab="Newspaper", ylab="Sales", col='red')
abline(lm(advertising$sales ~ advertising$newspaper), col = "blue")

wage <- read.csv(('https://github.com/JWarmenhoven/ISLR-python/blob/master/Notebooks/Data/Wage.csv'))
plot(wage$education, wage$wage,xlab="Years of Education", ylab="Income", xlim=(0,20), col='red')
