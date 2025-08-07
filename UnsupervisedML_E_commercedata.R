
# -----------------------------------------------
# 🧠 E-commerce Customer Segmentation using K-Means
# Demonstration of randomness vs reproducibility
# Author: Myungje Kim
# -----------------------------------------------

# 📦 Load required packages
install.packages(c("tidyverse", "factoextra", "cluster", "scales", "gridExtra"))
library(tidyverse)
library(factoextra)
library(cluster)
library(scales)
library(gridExtra)

# 🧪 STEP 1: Simulate Data (if 'Mall_Customers.csv' not available)
# We'll create a sample dataset with 3 key features
set.seed(0)
df <- data.frame(
  Age = sample(18:70, 200, replace = TRUE),
  Annual.Income..k.. = sample(15:137, 200, replace = TRUE),
  Spending.Score..1.100. = sample(1:100, 200, replace = TRUE)
)

# 🧹 STEP 2: Normalize data for clustering
df_scaled <- scale(df)

# 🔁 STEP 3: Run KMeans WITHOUT setting a seed (results vary)
km1 <- kmeans(df_scaled, centers = 5, nstart = 25)
km2 <- kmeans(df_scaled, centers = 5, nstart = 25)
km3 <- kmeans(df_scaled, centers = 5, nstart = 25)

# ✅ STEP 4: Run KMeans WITH set.seed() for reproducibility
set.seed(123)
km_fixed <- kmeans(df_scaled, centers = 5, nstart = 25)

# 🧮 STEP 5: Use PCA for 2D visualization of clusters
pca <- prcomp(df_scaled)
pca_df <- as.data.frame(pca$x[, 1:2])  # Use first two principal components
colnames(pca_df) <- c("PCA1", "PCA2")

# Add cluster labels to PCA data
pca_df$Cluster1 <- as.factor(km1$cluster)
pca_df$Cluster2 <- as.factor(km2$cluster)
pca_df$Cluster3 <- as.factor(km3$cluster)
pca_df$ClusterFixed <- as.factor(km_fixed$cluster)

# 📈 STEP 6: Plot and compare all runs side-by-side
p1 <- ggplot(pca_df, aes(PCA1, PCA2, color = Cluster1)) +
  geom_point() + ggtitle("Run 1 (No Seed)") + theme_minimal()

p2 <- ggplot(pca_df, aes(PCA1, PCA2, color = Cluster2)) +
  geom_point() + ggtitle("Run 2 (No Seed)") + theme_minimal()

p3 <- ggplot(pca_df, aes(PCA1, PCA2, color = Cluster3)) +
  geom_point() + ggtitle("Run 3 (No Seed)") + theme_minimal()

p4 <- ggplot(pca_df, aes(PCA1, PCA2, color = ClusterFixed)) +
  geom_point() + ggtitle("Run 4 (With Seed)") + theme_minimal()

grid.arrange(p1, p2, p3, p4, nrow = 1)

# 💬 INTERPRETATION:
# Runs 1–3: Cluster assignments differ because no seed is set.
# Run 4: Cluster boundaries are stable and reproducible.
# This illustrates the importance of setting a seed when using KMeans.

# 📊 Optional: Show cluster centers
print("Cluster Centers with Seed:")
print(km_fixed$centers)

# 📌 Business Insight:
# Inconsistent clusters can lead to confusion in reporting.
# Reproducibility is critical when deploying models or creating dashboards.
