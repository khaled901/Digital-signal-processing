
%% Low-Light Image Enhancement
clear; clc; close all;

rng(1);

%% 1. Download pretrained model
dataDir = fullfile(tempdir, "Sony2025");

if ~exist(dataDir, "dir")
    mkdir(dataDir);
end

modelFile = fullfile(dataDir, ...
    "trainedLowLightCameraPipelineNet.mat");

if ~isfile(modelFile)

    fprintf("Downloading pretrained model...\n");

    modelURL = "https://ssd.mathworks.com/supportfiles/" + ...
        "vision/data/trainedLowLightCameraPipelineDlnetwork.zip";

    zipFile = fullfile(dataDir, ...
        "trainedLowLightCameraPipelineDlnetwork.zip");

    websave(zipFile, modelURL);
    unzip(zipFile, dataDir);

    fprintf("Download complete.\n");

end

%% 2. Load pretrained network
load(modelFile, "netTrained");

%% 3. Read input image
I = imread("Example_03.png");

I = im2single(imresize(I, [512 512]));

% Convert grayscale image to RGB if necessary
if size(I, 3) == 1
    I = repmat(I, 1, 1, 3);
end

%% 4. Simulate low-light and noise

% Modified brightness factor
darkFactor = 0.8;

I_dark = I * darkFactor;

% Reduced Gaussian noise
noiseVariance = 0.00001;

I_dark_noisy = imnoise(I_dark, ...
    "gaussian", 0, noiseVariance);

%% 5. Create fake RAW input
I_gray = rgb2gray(I_dark_noisy);

rawFake = repmat(I_gray, 1, 1, 4);

%% 6. Prepare network input
input = dlarray(rawFake, "SSCB");

if canUseGPU
    input = gpuArray(input);
end

%% 7. Run pretrained network
out = predict(netTrained, input);

%% 8. Convert network output
out = gather(extractdata(out));
out = squeeze(out);

% Keep pixel values within valid range
out = min(max(out, 0), 1);

out = im2uint8(out);

%% 9. Improve image contrast
enhanced = imadjust(out, stretchlim(out), []);

%% 10. Display results
figure("Name", "Low-Light Image Enhancement", ...
    "Color", "white");

subplot(2,2,1);
imshow(I);
title("Original Image");

subplot(2,2,2);
imshow(I_dark_noisy);
title("Dark and Noisy");

subplot(2,2,3);
imshow(out);
title("Network Output");

subplot(2,2,4);
imshow(enhanced);
title("Improved Result");

%% 11. Save results
imwrite(I_dark_noisy, "dark_noisy.png");

imwrite(out, "network_output.png");

imwrite(enhanced, "enhanced_result.png");

exportgraphics(gcf, "comparison.png", ...
    "Resolution", 300);

fprintf("All results saved successfully.\n");
