# Image Compression Using K-means (Vector Quantization) in R

This project applies K-means clustering and kernel K-means to image pixel data to perform vector quantization, an image compression technique. Each pixel is treated as a data point with RGB values, and cluster centroids represent compressed color values.

### 🔍 Key Steps
• Loading and exploring pixel-level image data  
• Extracting RGB channels  
• Converting RGB data into a numeric matrix  
• Visualizing the original image using RGB values  
• Running K-means for K = 1 to 10 and evaluating total within-cluster SSE  
• Identifying the optimal number of clusters  
• Applying K-means with K = 8  
• Replacing each pixel’s RGB with its centroid’s RGB value  
• Reconstructing and visualizing the compressed image  
• Applying kernel K-means (K = 2, linear kernel)  
• Evaluating cluster sizes and centroids  

### 🧰 Tools Used
• R / RStudio  
• ggplot2  
• kernlab  

### 🎯 Goal
To compress an image using vector quantization and compare the original image with a centroid-based reconstruction.

### 📝 Problem Statement
The objective of this project is to cluster image pixels based on RGB color similarity. By grouping similar colors and replacing pixel values with their cluster centroids, we compress the image while preserving its main visual structure. We evaluate SSE across multiple K values and also apply kernel K-means to explore non-linear clustering behavior.
