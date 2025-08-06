library(MetBrewer)
library(learnPopGen)

## Hawk-Dove Game - for allelopathy under elevated CO2
# V=ResourceValue, C=Cost

#historical CO2
V=2
C.N=1 #density dep
C.I=2.2
time<-15

M1 <- matrix(c((V-(2*C.I))/2,V-(C.I)/2,V,V-C.N),2,2)
hist_CO2 <- hawk.dove(p=c(0.1,0.9),M=M1,time=time)

V2=2.5



M2 <- matrix(c((V2-(C.I))/2,V2-(2*C.I)/2,V2,V2-C.N),2,2)
future_CO2 <- hawk.dove(p=c(0.1,0.9),M=M2,time=time)



quartz()
par(mfrow=c(1,2), mar=c(5,5,2,3),cex.lab=1.6,cex.main=2)
cols <- c("gray20","#C04F15")
plot(1:time, hist_CO2$dove,type="l", lwd=6, ylim=c(0,1), col=cols[1], 
     xlab="Time", ylab="Relative abundance",main=expression("Historical CO"[2]),
     bty="n")
box(lwd=3)
lines(1:time, hist_CO2$hawk, lwd=6, col=cols[2])
legend("topleft", legend=c("Non-allelopathic","Allelopathic"), lwd=6, bty="n", col=cols[c(1,2)],
       horiz=TRUE,cex=1.5)

plot(1:time, future_CO2$dove,type="l", lwd=6, ylim=c(0,1),col=cols[1], 
     xlab="Time", ylab="Relative abundance",main=expression("Elevated CO"[2]),
     bty="n")
box(lwd=3)
lines(1:time, future_CO2$hawk,lwd=6, col=cols[2])