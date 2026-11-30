
# Lab 5: Edge Detection and Segmentation

## Introduction

The purpose of this lab is to understand edge detection and image segmentation using MATLAB.

Four edge detection methods were compared: Sobel, Prewitt, Canny, and Laplacian of Gaussian (LoG).

Otsu thresholding was also used to convert the grayscale image into a binary image and identify connected regions.

## 1. Basic Derivative Filters

The Sobel and Prewitt operators were applied to the grayscale image.

![Sobel and Prewitt](./01_Sobel_Prewitt.png)

Both operators use first-order derivatives to detect changes in pixel intensity.

Edges are related to high-frequency components because they represent rapid changes in image intensity.

The results were:

- Sobel: 4757 edge pixels.
- Prewitt: 4740 edge pixels.

Both methods detected almost the same number of edge pixels.

## 2. Canny Edge Detection

The Canny edge detector was applied using two threshold values:

- Low threshold: 0.05
- High threshold: 0.2

![Canny Edges](./02_Canny_Edges.png)

The Canny method uses several stages:

- Gaussian smoothing.
- Gradient calculation.
- Non-maximum suppression.
- Double thresholding.
- Edge tracking by hysteresis.

Canny detected 6821 edge pixels in this experiment.

## 3. Laplacian of Gaussian (LoG)

The Laplacian of Gaussian operator was applied to detect edges using second-order derivatives.

![LoG Edges](./03_LoG_Edges.png)

The method first smooths the image using a Gaussian filter and then detects edges using zero crossings of the Laplacian response.

LoG detected 8386 edge pixels, which was the highest number among the four methods.

However, detecting more edge pixels does not necessarily mean better edge detection.

## 4. Image Segmentation Using Otsu

The Otsu method was used to automatically calculate a threshold for image segmentation.

The calculated threshold was:

Otsu threshold = 0.3961

![Otsu Segmentation](./04_Otsu_Segmentation.png)

Pixels above the threshold were converted to white, while pixels equal to or below the threshold were converted to black.

### Histogram Analysis

![Otsu Histogram](./05_Otsu_Histogram.png)

The histogram shows the distribution of pixel intensity values.

Otsu automatically selects a threshold that separates pixels into two classes by maximizing the between-class variance.

## 5. Region Labeling

The bwlabel function was used to identify connected foreground regions in the binary image.

The label2rgb function was used to visualize the regions using different colors.

![Labeled Regions](./06_Labeled_Regions.png)

The total number of connected regions was 89.

These regions represent connected groups of foreground pixels, not necessarily 89 separate physical objects.

## 6. Edge Detection Comparison

![Edge Comparison](./07_Edge_Comparison.png)

The total number of pixels in the original image was 196608.

| Operator | Edge Pixels | Percentage |
|---|---:|---:|
| Sobel | 4757 | 2.42% |
| Prewitt | 4740 | 2.41% |
| Canny | 6821 | 3.47% |
| LoG | 8386 | 4.27% |

### Results Analysis

Sobel and Prewitt produced similar edge pixel counts.

Canny detected more edge pixels than Sobel and Prewitt.

LoG detected the highest number of edge pixels.

Edge detection quality should also be evaluated visually because a higher number of edge pixels does not always indicate a better result.

## 7. Short Reflections

### Question 1: Which operator gives the thinnest, cleanest edges?

Canny generally produces thin and clean edges because it uses non-maximum suppression and edge tracking.

These steps help remove unnecessary edge responses and preserve important edges.

### Question 2: Why does Canny outperform simple gradient filters?

Canny uses multiple processing stages instead of only calculating the gradient.

It reduces noise, removes unnecessary edge responses, and connects weak edges to strong edges.

This often produces more accurate and continuous edges than simple gradient filters.

### Question 3: How does Otsu relate to histogram-based thresholding?

Otsu uses the image histogram to automatically find a suitable threshold.

It separates pixels into two classes by maximizing the variance between the classes.

This allows image segmentation without manually selecting a threshold.

## AI Usage and Verification

AI was used to help organize the MATLAB code, explain the edge detection methods, and prepare the documentation.

The MATLAB script was executed successfully.

The actual threshold value, number of connected regions, and edge pixel counts were used in this report.

## Conclusion

In this lab, I learned how to detect edges using Sobel, Prewitt, Canny, and LoG operators.

I also learned how to use Otsu thresholding for automatic image segmentation and how to identify connected regions.

The experiment showed that different edge detection methods produce different results and that both numerical and visual evaluation are important.
