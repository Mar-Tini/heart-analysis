library(dplyr)
library(ggplot2)
library(caret)  
library(pROC)


train <- read_csv("data/processed/train.csv",show_col_types = FALSE)
test <- read_csv("data/processed/test.csv",show_col_types = FALSE)

# Modèle logistique
log_model <- glm(output ~ ., data = train, family = binomial)
summary(log_model)


# Prédictions sur test

# Probabilités
pred_probs <- predict(log_model, newdata = test, type = "response")

# Classes 0/1
pred_class <- ifelse(pred_probs > 0.5, 1, 0)


#  Évaluation 
acc <- mean(pred_class == test$output)
print(paste("Accuracy =", round(acc, 5)))

# Matrice de confusion
confusionMatrix(factor(pred_class), factor(test$output))

# ROC et AUC
roc_obj <- roc(test$output, pred_probs)
plot(roc_obj, col="blue", main="Courbe ROC - Modèle Logistique")
auc_value <- auc(roc_obj)
print(paste("AUC =", round(auc_value, 3)))


# Visualisation

# age vs probabilité prédite
pred_age <- ggplot(test, aes(x = age, y = pred_probs, color = factor(output, levels=c(0,1),labels = c("Pas de maladie", "Maladie")))) +
  geom_point(alpha = 0.7) +
  theme_minimal() +
  labs(color="Output", y="Probabilité prédite", 
       title="Probabilités prédites par âge (Test set)")

dir.create("report", showWarnings = FALSE, recursive = TRUE)

ggsave("report/prédites_par_âge.png", plot = pred_age, width = 8, height = 6, dpi = 300)

