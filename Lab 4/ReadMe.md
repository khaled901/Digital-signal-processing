
# Lab 4: Noise and Filtering

## Introduction

The purpose of this lab is to understand different types of image noise and compare filtering methods using MATLAB.

The lab also uses Mean Square Error (MSE) and Signal-to-Noise Ratio (SNR) to evaluate image quality.

## 1. Adding Different Noise Types

The original image was converted to grayscale.

Two types of noise were added:

- Gaussian noise with a mean of 0 and variance of 0.01.
- Salt and pepper noise with a density of 0.05.

![Noise Types](./01_Noise_Types.png)

Gaussian noise causes random changes in pixel intensity.

Salt and pepper noise creates random black and white pixels in the image.

## 2. Image Quality Metrics

MSE and SNR were calculated to measure image quality before filtering.

| Noise Type | MSE | SNR (dB) |
|---|---:|---:|
| Gaussian | 0.0097 | 11.49 |
| Salt and Pepper | 0.0158 | 9.34 |

![Quality Metrics](./02_Quality_Metrics.png)

MSE measures the difference between the original and noisy images.

A lower MSE means less error.

SNR measures the signal power compared to the noise or error power.

A higher SNR means better image quality according to this metric.

## 3. Linear Filtering

Two linear filters were applied:

- 3 x 3 mean filter.
- 3 x 3 Gaussian filter with sigma = 0.7.

![Linear Filtering](./03_Linear_Filtering.png)

The mean filter calculates the average value of neighboring pixels.

The Gaussian filter calculates a weighted average, giving more weight to pixels near the center.

Both filters reduce noise, but they can also blur edges and fine details.

## 4. Nonlinear Filtering

A 3 x 3 median filter was applied to both noisy images.

![Median Filtering](./04_Median_Filtering.png)

The median filter replaces each pixel with the median value of its neighboring pixels.

It is especially effective for removing salt and pepper noise because extreme pixel values can be removed without averaging them with other pixels.

## 5. Comparison After Filtering

### MSE Results

| Filter | Gaussian Noise | Salt and Pepper Noise |
|---|---:|---:|
| Noisy image | 0.0097 | 0.0158 |
| Mean | 0.0013 | 0.0021 |
| Gaussian | 0.0018 | 0.0031 |
| Median | 0.0019 | 0.0001 |

### SNR Results

| Filter | Gaussian Noise (dB) | Salt and Pepper Noise (dB) |
|---|---:|---:|
| Noisy image | 11.486 | 9.3358 |
| Mean | 20.293 | 18.042 |
| Gaussian | 18.681 | 16.392 |
| Median | 18.598 | 30.316 |

![Filter Comparison](./05_Filter_Comparison.png)

### Results Analysis

For Gaussian noise, the mean filter achieved the best result in this experiment.

It produced the lowest MSE of 0.0013 and the highest SNR of 20.293 dB.

For salt and pepper noise, the median filter achieved the best result.

It produced an MSE of approximately 0.0001 and an SNR of 30.316 dB.

All three filters improved the image quality compared to the noisy images according to the calculated metrics.

The results show that selecting the correct filter depends on the type of noise.

## 6. Short Reflections

### Question 1: Which noise is best removed by the median filter? Why?

The median filter is best for salt and pepper noise.

It removes extreme black and white pixel values by selecting the middle value of neighboring pixels.

This helps remove impulse noise while preserving image details better than averaging.

### Question 2: Why does linear filtering blur edges more?

Linear filters calculate an average of neighboring pixel values.

Near an edge, dark and bright pixels are averaged together.

This reduces the difference between them and makes the edge less sharp.

### Question 3: How could we design adaptive filters to preserve detail?

An adaptive filter can change its behavior based on local image properties.

It can apply stronger smoothing in uniform or noisy areas and weaker smoothing near edges.

This helps reduce noise while preserving important image details.

## AI Usage and Verification

AI was used to help organize the MATLAB code, calculate SNR, explain the filtering methods, and prepare the documentation.

The MATLAB script was executed successfully, and the actual MSE and SNR results were used to compare the filters.

## Conclusion

In this lab, I learned how to add Gaussian and salt and pepper noise to an image.

I compared mean, Gaussian, and median filters using MSE and SNR.

The mean filter performed best for Gaussian noise in this experiment, while the median filter performed best for salt and pepper noise.

The results demonstrate the importance of choosing a suitable filter for each type of noise.
