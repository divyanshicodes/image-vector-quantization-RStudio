# Image Compression Using K-means (Vector Quantization)
# Author: Divyanshi Mishra

install.packages("ggplot2")
install.packages("kernlab")

library(ggplot2)
library(kernlab)

# 1. Load dataset
# myImg should be loaded from mario.RData
# load("mario.RData")  # Uncomment when running locally

# Check number of pixels
summary(myImg)   # 166,500 pixels

# 2. Extract RGB data
rgbData <- myImg[, c("R", "G", "B")]

# 2a. Check structure
str(rgbData)

# 2b. Convert to matrix
rgbData_matrix <- as.matrix(rgbData)
str(rgbData_matrix)

# 3. Plot original image
g <- ggplot(data = myImg, aes(X, Y))
g + geom_point(col = rgb(rgbData))

# 4. K-means clustering for K = 1 to 10
tot_within <- c()
for (k in 1:10) {
  km <- kmeans(rgbData, centers = k, nstart = 20)
  tot_within[k] <- km$tot.withinss
}
print(tot_within)

# 5. Apply K-means with K = 8
km8 <- kmeans(rgbData, centers = 8, nstart = 20)

# Centroid values
km8$centers

# 5b. Copy rgbData
rgbData2 <- rgbData

# 5c. Replace pixel RGB with centroid RGB
for (i in 1:nrow(rgbData2)) {
  rgbData2[i, ] <- km8$centers[km8$cluster[i], ]
}

# 5d. Plot compressed image
g <- ggplot(data = myImg, aes(X, Y))
g + geom_point(col = rgb(rgbData2/255))

# 6. Kernel K-means
set.seed(123)
km_kernel <- kkmeans(as.matrix(rgbData), centers = 2, kernel = "vanilladot")

# 6a. Cluster assignment + size
km_kernel@cluster
table(km_kernel@cluster)