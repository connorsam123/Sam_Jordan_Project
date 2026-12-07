# Sam_Jordan_Project
# SE375 Design of Experiments Project – Statapult

## 1. Project Overview

The purpose of this project was to determine which factors of the Statapult significantly influence projectile launch distance and whether interaction effects exist between these factors. The results of the screening experiment were then used to develop a targeting solution for an assigned distance of 55 inches.

## 2. Experimental Design

Our group conducted a $2^3$ full factorial experiment with four replicates of each factor-level combination, resulting in 32 observations. A full factorial design allowed us to evaluate all main effects and interaction effects without confounding.

| Factor | Description | Low (-1) | High (+1) |
|---|---|---|---|
| A | Ball Type | Smooth | Dimpled |
| B | Stop Angle | 1 | 4 |
| C | Tension Pin | 1 | 4 |

Hook position was held constant at position 1, and arm angle remained fixed throughout the experiment. The response variable was the distance traveled by the projectile, measured in inches.

## 3. Statistical Analysis

### Correlation Analysis

<img width="500" height="125" alt="image" src="https://github.com/user-attachments/assets/40b199c7-452b-48cd-b867-8e7be9b956c8" />


Correlation analysis was conducted to determine the direction and strength of the linear relationships between the numerical factors and launch distance.

| Factor | Correlation |
|---|---:|
| Tension Pin | -0.6203 |
| Stop Angle | 0.5450 |

Tension pin had a negative correlation with launch distance, while stop angle had a positive correlation. Tension pin exhibited the stronger linear relationship with launch distance.

### Multiple Linear Regression

<img width="709" height="589" alt="image" src="https://github.com/user-attachments/assets/68379d01-c8dc-45b5-b863-c414302ac21a" />


A multiple linear regression model was developed using the three main factors, three two-factor interactions, and one three-factor interaction.

The model produced the following results:

| Statistic | Value |
|---|---:|
| R-squared | 0.7994 |
| Adjusted R-squared | 0.7409 |
| Residual Standard Error | 15.89 inches |
| Overall Model P-value | 5.54 × 10⁻⁷ |

The model explains approximately 80% of the observed variation in launch distance. The overall model is statistically significant at an alpha level of 0.05, indicating that the factors included in the model are useful in predicting launch distance. However, the residual standard error indicates that considerable uncertainty remains in individual launches.

### Analysis of Variance (ANOVA)

<img width="693" height="355" alt="image" src="https://github.com/user-attachments/assets/1369efc1-ffa3-4467-8c4c-d54a1ba2b6be" />


An ANOVA was conducted to determine which main effects and interaction effects significantly influenced launch distance. An alpha level of 0.05 was used to determine statistical significance.

| Factor or Interaction | F-Statistic | P-value | Significant? |
|---|---:|---:|---|
| A – Ball Type | 8.05 | 0.00911 | Yes |
| B – Stop Angle | 35.43 | 0.00000383 | Yes |
| C – Tension Pin | 45.91 | 0.000000523 | Yes |
| A:B | 5.41 | 0.02884 | Yes |
| A:C | 0.17 | 0.68425 | No |
| B:C | 0.30 | 0.59068 | No |
| A:B:C | 0.04 | 0.85158 | No |

All three main factors were statistically significant, with tension pin having the greatest effect on launch distance, followed by stop angle and ball type.

The interaction between ball type and stop angle was also statistically significant, indicating that the effect of changing the stop angle depends on the type of ball used. No other interaction effects were statistically significant.

### Factor Effects

<img width="835" height="491" alt="image" src="https://github.com/user-attachments/assets/cbc3ea76-9421-48c2-b539-9ac66ee17b9e" />


The boxplots were used to visualize the relationship between each factor and launch distance.

| Factor | Low-Level Mean (in.) | High-Level Mean (in.) | Main Effect (in.) |
|---|---:|---:|---:|
| Ball Type | 57.44 | 73.38 | +15.94 |
| Stop Angle | 48.69 | 82.13 | +33.44 |
| Tension Pin | 84.44 | 46.38 | -38.06 |

Increasing the stop angle from position 1 to position 4 increased the average launch distance by approximately 33 inches. Increasing the tension pin from position 1 to position 4 decreased the average launch distance by approximately 38 inches. Switching from a smooth ball to a dimpled ball increased the average launch distance by approximately 16 inches.

These results further support the ANOVA findings that tension pin and stop angle are the most influential factors.

## 4. Targeting Solution

<img width="678" height="292" alt="image" src="https://github.com/user-attachments/assets/61dadc75-f10c-403b-8fb2-068291d7f07d" />


Using the multiple linear regression model, we predicted the launch distance for all eight possible factor-level combinations. The absolute difference between each predicted distance and the assigned target of 55 inches was calculated to determine the best combination of settings.

The model recommended the following configuration:

| Factor | Recommended Setting |
|---|---|
| Ball Type | Smooth |
| Stop Angle | 4 |
| Tension Pin | 4 |
| Hook Position | 1 |
| Arm Angle | Fixed |
| Predicted Distance | 49.50 inches |
| Predicted Absolute Error | 5.50 inches |

This configuration was selected because it produced the predicted launch distance closest to the assigned target among the eight tested configurations.

## 5. Targeting Experiment Results

Three additional launches were conducted during the targeting experiment.

| Trial | Distance (in.) |
|---|---:|
| 1 | 58 |
| 2 | 48 |
| 3 | 57 |
| Average | 54.33 |

The targeting experiment produced an average launch distance of 54.33 inches, resulting in an absolute error of 0.67 inches and a percent error of approximately 1.21%.

Although the observed average differed from the predicted distance of 49.50 inches, the targeting solution successfully produced an average distance close to the assigned target. The variation between individual launches demonstrates the uncertainty associated with the Statapult.

## 6. Limitations and Recommendations

One limitation of the experiment was the variation in launch distance between trials conducted with identical settings. For example, Trial 10 resulted in a launch distance of 170 inches, substantially greater than the other observations collected under the same configuration. This observation may have influenced the regression model and ANOVA results.

Additionally, only two levels of each factor were tested, limiting the ability of the model to evaluate intermediate settings or nonlinear relationships.

Future experiments should evaluate additional factor levels, increase the number of replicates, and standardize the launch and measurement procedures to reduce uncertainty.

## 7. Conclusion

The full factorial experiment successfully identified ball type, stop angle, and tension pin as statistically significant factors influencing launch distance. A significant interaction was also identified between ball type and stop angle.

Tension pin and stop angle should be prioritized when adjusting the Statapult because they produced the largest main effects. Using the regression model, a targeting solution was developed that resulted in an average launch distance of 54.33 inches, only 0.67 inches away from the assigned target.

Overall, the experiment demonstrated the effectiveness of using statistical analysis and design of experiments to develop a targeting solution despite uncertainty in individual launch outcomes.

## 8. Repository Organization

- **code/** – R code used to conduct the statistical analysis and generate the targeting solution.
- **data/** – Experimental data used in the statistical analysis.
- **README.md** – Experimental design, statistical analysis, results, and recommendations.

## 9. Project Presentation

[Insert project presentation video link here]
