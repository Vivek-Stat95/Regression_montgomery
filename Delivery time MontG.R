#install.packages("robustbase")
#install.packages("plotly")
#install.packages("scatterplot3d")

library(plotly)
library(robustbase)
library(scatterplot3d)
df <- read.csv("https://vincentarelbundock.github.io/Rdatasets/csv/robustbase/delivery.csv", row.names=1)
df

pairs(df,
      main='Scatterplot matrix',
      pch=1,
      col='blue')

scatterplot3d(df$n.prod,
              df$distance,
              df$delTime,
              main= "Scatterplot",
              xlab="Cases",
              ylab="Distance",
              zlab="Time",
              pch=16,
              color = "blue")

plot_ly(df, x=df$n.prod, z = df$distance , y=df$delTime,
        type="scatter3d", mode="markers",
        marker = list(size=4,color='blue')
        )%>%
  layout(scene=list(
    xaxis=list(title="Cases"),
    yaxis=list(title="Distance"),
    zaxis= list(title="Time")
  ))
y<-df$delTime
x0<-rep(1, times=length(x1))
x1<-df$n.prod
x2<-df$distance

X = cbind(x0,x1,x2)
X = as.matrix(X)

X_trans = t(X)
X_trans
Xp_X = X_trans%*%X
Xp_X_inv = solve(Xp_X)
Xp_y = X_trans%*%y
beta_cap = Xp_X_inv%*%Xp_y
beta_cap



