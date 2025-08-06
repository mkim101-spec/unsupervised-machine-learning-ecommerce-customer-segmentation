# unsupervised-machine-learning-ecommerce-customer-segmentation
In this project, I used **K-Means clustering** to segment customers based on their digital behavior on an e-commerce platform. This helps companies understand different types of users — like who uses the app more, who spends the most, and which group might need better engagement.

## 📦 Dataset

This dataset comes from the `seaborn` sample datasets and includes basic customer information like:
- Average session length
- Time spent on the website
- Time spent on the app
- Length of membership
- Yearly amount spent

I used these behavioral features for clustering.

📥 **Dataset link**:  
https://raw.githubusercontent.com/mwaskom/seaborn-data/master/customer.csv

---

## 🔍 Goal

To find patterns or groupings in customer behavior that the business can use to:
- Improve user experience
- Target marketing more effectively
- Prioritize product features (e.g., mobile vs. web)

---

## 🛠 Tools Used

- **R**
- `tidyverse` for wrangling
- `cluster` and `factoextra` for modeling + visualization
- `ggplot2` for plots

---

## 📊 Method Summary

1. Loaded and scaled behavioral features
2. Used the **Elbow Method** and **Silhouette Score** to find the best number of clusters (I used k = 4)
3. Ran **K-Means clustering**
4. Visualized the clusters using PCA
5. Profiled each cluster to understand what makes them different

---

## ✅ What I Found

The model created 4 clear customer segments:

- **Cluster 1** – High spenders who use the mobile app more
- **Cluster 2** – Website-focused users with lower engagement
- **Cluster 3** – Long-term members with moderate spending
- **Cluster 4** – Newer or low-spending customers

This kind of segmentation can help a company know:
- Who to upsell
- Who needs retention efforts
- Where to invest in product features

---

## ⚠️ Notes and Limitations

| Thing I Noticed | What I Did |
|-----------------|------------|
| Different features have different scales | I used `scale()` to normalize everything before clustering |
| Choosing `k` is subjective | I used both the elbow method and silhouette method |
| Clusters don’t come with labels | I interpreted them using mean values per cluster |
| PCA only shows 2D | Used it for visual clarity, not model accuracy |

---

## 📁 Files Included

| File | Description |
|------|-------------|
| `customer_segmentation.R` | Full R script |
| `ecommerce_customer_segments.csv` | Dataset with cluster labels |
| `cluster_plot.png` | PCA visualization |
| `README.md` | This file 😊 |

---

## 🧠 Next Steps

This project can be extended with:
- Dimensionality reduction (UMAP or t-SNE)
- Hierarchical clustering for comparison
- Turning this into a recommendation system or marketing campaign simulation

---

## 📬 Contact

Myungje Kim
📧 kkumedic@gmail.com  
https://github.com/mkim101-spec
