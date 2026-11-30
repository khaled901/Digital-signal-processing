
%% Lab 4: Noise and Filtering
close all; clear; clc;

% Reproducible noise
rng(1);

%% 0) Load image

if exist('peppers.png','file')
    I0 = imread('peppers.png');
else
    I0 = repmat(imread('cameraman.tif'),1,1,3);
end

I = im2double(rgb2gray(I0));

%% 1) Add different noise types

I_gauss = imnoise(I,'gaussian',0,0.01);
I_sp = imnoise(I,'salt & pepper',0.05);

figure;
montage({I,I_gauss,I_sp},'Size',[1 3]);
title('Original | Gaussian noise | Salt & pepper noise');

saveas(gcf,'01_Noise_Types.png');

%% 2) Compute quality metrics

MSE_gauss = immse(I_gauss,I);
MSE_sp = immse(I_sp,I);

SNR_gauss = 10*log10(mean(I(:).^2)/MSE_gauss);
SNR_sp = 10*log10(mean(I(:).^2)/MSE_sp);

fprintf('MSE Gaussian: %.4f\n',MSE_gauss);
fprintf('MSE Salt & Pepper: %.4f\n',MSE_sp);

fprintf('SNR Gaussian: %.2f dB\n',SNR_gauss);
fprintf('SNR Salt & Pepper: %.2f dB\n',SNR_sp);

figure;

subplot(1,2,1);
bar([MSE_gauss MSE_sp]);
xticklabels({'Gaussian','Salt & Pepper'});
ylabel('MSE');
title('MSE Before Filtering');
grid on;

subplot(1,2,2);
bar([SNR_gauss SNR_sp]);
xticklabels({'Gaussian','Salt & Pepper'});
ylabel('SNR (dB)');
title('SNR Before Filtering');
grid on;

saveas(gcf,'02_Quality_Metrics.png');

%% 3) Linear filtering (Mean and Gaussian)

h_avg = fspecial('average',3);

I_avg_gauss = imfilter(I_gauss,h_avg,'replicate');
I_avg_sp = imfilter(I_sp,h_avg,'replicate');

h_gauss = fspecial('gaussian',[3 3],0.7);

I_gauss_gauss = imfilter(I_gauss,h_gauss,'replicate');
I_gauss_sp = imfilter(I_sp,h_gauss,'replicate');

figure;
montage({I_gauss,I_avg_gauss,I_gauss_gauss, ...
         I_sp,I_avg_sp,I_gauss_sp},'Size',[2 3]);

title('Top: Gaussian | Bottom: S&P | Noisy, Mean, Gaussian');

saveas(gcf,'03_Linear_Filtering.png');

%% 4) Nonlinear filtering (Median)

I_med_gauss = medfilt2(I_gauss,[3 3]);
I_med_sp = medfilt2(I_sp,[3 3]);

figure;
montage({I_avg_sp,I_med_sp, ...
         I_avg_gauss,I_med_gauss},'Size',[2 2]);

title('Top: Mean vs Median (S&P) | Bottom: Gaussian noise');

saveas(gcf,'04_Median_Filtering.png');

%% 5) Compare metrics after filtering

MSE_avg_gauss = immse(I_avg_gauss,I);
MSE_gauss_gauss = immse(I_gauss_gauss,I);
MSE_med_gauss = immse(I_med_gauss,I);

MSE_avg_sp = immse(I_avg_sp,I);
MSE_gauss_sp = immse(I_gauss_sp,I);
MSE_med_sp = immse(I_med_sp,I);

MSE_results = [
    MSE_gauss MSE_avg_gauss MSE_gauss_gauss MSE_med_gauss;
    MSE_sp MSE_avg_sp MSE_gauss_sp MSE_med_sp
];

SNR_results = 10*log10(mean(I(:).^2)./MSE_results);

fprintf('\n--- MSE Comparison ---\n');

fprintf('Gaussian noise:\n');
fprintf('Original: %.4f\n',MSE_gauss);
fprintf('Mean: %.4f\n',MSE_avg_gauss);
fprintf('Gaussian: %.4f\n',MSE_gauss_gauss);
fprintf('Median: %.4f\n',MSE_med_gauss);

fprintf('\nSalt & Pepper noise:\n');
fprintf('Original: %.4f\n',MSE_sp);
fprintf('Mean: %.4f\n',MSE_avg_sp);
fprintf('Gaussian: %.4f\n',MSE_gauss_sp);
fprintf('Median: %.4f\n',MSE_med_sp);

disp('SNR Results (dB):');
disp(array2table(SNR_results, ...
    'VariableNames',{'Noisy','Mean','Gaussian','Median'}, ...
    'RowNames',{'GaussianNoise','SaltPepperNoise'}));

figure;

subplot(1,2,1);
bar(MSE_results');
xticklabels({'Noisy','Mean','Gaussian','Median'});
legend('Gaussian Noise','Salt & Pepper');
ylabel('MSE');
title('MSE Comparison');
grid on;

subplot(1,2,2);
bar(SNR_results');
xticklabels({'Noisy','Mean','Gaussian','Median'});
legend('Gaussian Noise','Salt & Pepper');
ylabel('SNR (dB)');
title('SNR Comparison');
grid on;

saveas(gcf,'05_Filter_Comparison.png');

disp('Lab 4 completed successfully.');
