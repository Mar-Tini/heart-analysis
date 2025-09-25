# Projet Classification Binaire - Modèle Logistique en R

## Description

Ce projet implémente un **modèle de régression logistique** pour prédire une variable binaire `output`.  

Le pipeline inclut :  
- Séparation des données en train/test (80/20).  
- Entraînement d’un modèle logistique.  
- Prédictions sur le jeu de test.  
- Évaluation du modèle avec Accuracy, matrice de confusion, ROC et AUC.  
- Visualisation des probabilités prédites selon la variable `age`.  

## Packages utilisés

- dplyr  
- ggplot2  
- caret  
- pROC  

## Résultats attendus

- Accuracy : ~0.83 (peut varier selon les données).  
- AUC : calculée sur le jeu de test.  
- Courbe ROC visualisant la performance du modèle.  
- Scatter plot des probabilités prédites vs `age`.  

  
