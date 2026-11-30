
# Lab 3: Frequency-Domain Filtering with FFT2

## Introduction

The purpose of this lab is to understand frequency-domain filtering using the 2D Fast Fourier Transform (FFT2) in MATLAB.

This lab covers frequency spectrum analysis, ideal and Gaussian low-pass filters, high-pass filtering, and the comparison between spatial-domain and frequency-domain filtering.

## 1. Magnitude Spectrum

The original image was converted to grayscale and transformed into the frequency domain using fft2.

The fftshift function was used to move the zero-frequency component to the center of the spectrum.

Logarithmic scaling was applied to make the frequency components easier to visualize.

![Magnitude Spectrum](./01_Magnitude_Spectrum.png)

Low frequencies are located near the center, while higher frequencies are located farther from the center.

## 2. Ideal and Gaussian Low-Pass Filters

Two low-pass filters were created in the frequency domain.

| Filter | Parameter |
|---|---|
| Ideal Low-Pass | Cutoff radius = 40 |
| Gaussian Low-Pass | Sigma = 20 |

![Low-Pass Masks](./02_Low_Pass_Masks.png)

The ideal filter removes frequencies above the cutoff radius completely.

The Gaussian filter gradually reduces higher frequencies, providing a smoother transition.

## 3. Applying Low-Pass Filters

The frequency-domain filters were multiplied by the Fourier transform of the original image.

The inverse Fourier transform was then used to convert the filtered results back into the spatial domain.

![Low-Pass Results](./03_Low_Pass_Results.png)

Both filters reduce high-frequency components and smooth the image.

The ideal filter can introduce ringing artifacts because of its sharp frequency cutoff.

The Gaussian filter provides smoother filtering with less ringing.

## 4. Gaussian High-Pass Filtering

The Gaussian high-pass filter was created using the complement of the low-pass filter.

H_HP = 1 - H_LP

![High-Pass Result](./04_High_Pass_Result.png)

The high-pass filter reduces low-frequency components and highlights edges and fine details in the image.

## 5. Spatial vs Frequency-Domain Filtering

Gaussian filtering was performed using two different methods:

- Spatial-domain filtering using imfilter.
- Frequency-domain filtering using fft2 and ifft2.

![Spatial vs Frequency](./05_Spatial_vs_Frequency.png)

According to the convolution theorem, convolution in the spatial domain corresponds to multiplication in the frequency domain.

Both methods smooth the image. However, the results may differ because different Gaussian parameters and boundary handling methods were used.

## 6. Short Reflections

### Question 1: Why does ideal low-pass filtering cause ringing?

The ideal low-pass filter has a sharp cutoff between accepted and rejected frequencies.

This sudden transition can create oscillations near sharp edges in the filtered image. This is known as the Gibbs phenomenon.

Gaussian filtering reduces this problem by providing a smoother frequency transition.

### Question 2: What does fftshift do visually?

The fftshift function moves the zero-frequency component to the center of the spectrum.

This makes the frequency spectrum easier to visualize and understand.

Low frequencies appear near the center, while high frequencies appear farther away.

### Question 3: When is frequency-domain filtering computationally preferable?

Frequency-domain filtering is usually preferable when processing large images with large filter kernels.

FFT-based filtering can reduce computational cost compared to direct spatial convolution with large kernels.

For small kernels, spatial-domain filtering can be faster and simpler.

## AI Usage and Verification

AI was used to help organize the MATLAB code, explain the filtering methods, and prepare the documentation.

The MATLAB results should be checked to verify that the filters behave as expected.

## Conclusion

In this lab, I learned how to transform an image from the spatial domain to the frequency domain using FFT2.

I also learned how low-pass and high-pass filters affect image details and how the convolution theorem connects spatial and frequency-domain filtering.

The lab demonstrates the advantages of Gaussian filtering and the limitations of ideal low-pass filtering.
