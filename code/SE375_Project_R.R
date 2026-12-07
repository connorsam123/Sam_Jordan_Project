data <- read.csv("SE375_Project_Excel_Tables.csv")

names(data) <- c("Trial", "Replicate", "Ball_Type",
               "Stop_Angle", "Hook_Position",
               "Tension_Pin", "Arm_Angle",
               "Distance", "A", "B", "C")


str(data)

cor(data$Distance, data$Tension_Pin)
cor(data$Distance, data$Stop_Angle)


# Multiple Linear Regression
model <- lm(Distance ~ A*B*C, data = data)
summary(model)

# ANOVA
anova(model)



settings <- expand.grid(
  A = c(-1, 1),
  B = c(-1, 1),
  C = c(-1, 1)
)

settings$Predicted <- predict(model, newdata = settings)

settings$Error <- abs(settings$Predicted - 55)
settings[which.min(settings$Error), ]

data$A <- as.factor(data$A)
data$B <- as.factor(data$B)
data$C <- as.factor(data$C)

par(mfrow = c(1,3))

plot(Distance ~ A, data = data, main = "Ball Type")
plot(Distance ~ B, data = data, main = "Stop Angle")
plot(Distance ~ C, data = data, main = "Tension Pin")
