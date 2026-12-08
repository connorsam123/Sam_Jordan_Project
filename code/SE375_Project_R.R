data <- read.csv("SE375_Project_Excel_Tables.csv")
#Changes column headers
names(data) <- c("Trial", "Replicate", "Ball_Type",
               "Stop_Angle", "Hook_Position",
               "Tension_Pin", "Arm_Angle",
               "Distance", "A", "B", "C")

#Checks for correct variable types
str(data)
#Checks for correlation between treatments
cor(data$Distance, data$Tension_Pin)
cor(data$Distance, data$Stop_Angle)


# Multiple Linear Regression
model <- lm(Distance ~ A*B*C, data = data)
summary(model)

# ANOVA
anova(model)
#Residual plots
par(mfrow = c(2,2))
plot(model)
#Shapiro Tests
shapiro.test(residuals(model))
#Prediction code for 55 inches
settings <- expand.grid(
  A = c(-1, 1),
  B = c(-1, 1),
  C = c(-1, 1)
)

settings$Predicted <- predict(model, newdata = settings)

settings$Error <- abs(settings$Predicted - 55)
settings[which.min(settings$Error), ]
#Sets data as factor
data$A <- as.factor(data$A)
data$B <- as.factor(data$B)
data$C <- as.factor(data$C)
#Main effects box plots
par(mfrow = c(1,3))

plot(Distance ~ A, data = data, main = "Ball Type")
plot(Distance ~ B, data = data, main = "Stop Angle")
plot(Distance ~ C, data = data, main = "Tension Pin")
