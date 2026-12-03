
# Low-Light Image Enhancement Using Deep Learning

## Project Overview

This project uses a pretrained deep learning network
in MATLAB to enhance low-light images without
training a new model.

## Methodology

1. Download and load the pretrained network.
2. Read and resize the input image to 512 x 512.
3. Simulate low-light conditions and Gaussian noise.
4. Generate a four-channel fake RAW input.
5. Process the image using the pretrained network.
6. Apply contrast enhancement using imadjust.
7. Display and save the results.

## Modifications

The following changes were made to the original script:

- Increased darkFactor from 0.03 to 0.8.
- Reduced Gaussian noise variance from 0.002 to 0.00001.
- Added imadjust to improve image contrast.
- Added automatic saving of the output images.

These modifications helped preserve image details
and improve visibility.

## Original Image

![Original Image](Example_03.png)

## Dark and Noisy Image

![Dark Image](dark_noisy.png)

## Network Output

![Network Output](network_output.png)

## Enhanced Result

![Enhanced Result](enhanced_result.png)

## Results Comparison

![Comparison](comparison.png)

## Requirements

- MATLAB
- Deep Learning Toolbox
- Image Processing Toolbox

## Conclusion

The pretrained network improved the visibility
of the low-light image. Additional contrast
enhancement made image details clearer.
Some noise remains because the network uses
simulated RAW input instead of real RAW data.
