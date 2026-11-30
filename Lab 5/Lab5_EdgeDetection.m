
%% Lab 5: Edge Detection and Segmentation

close all; clear; clc;

%% 0) Load image

if exist('peppers.png','file')
    I0 = imread('peppers.png');
else
    I0 = repmat(imread('cameraman.tif'),1,1,3);
end

I = im2double(rgb2gray(I0));

%% 1) Basic derivative filters (Sobel, Prewitt)

edges_sobel = edge(I,'Sobel');
edges_prewitt = edge(I,'Prewitt');

figure;
montage({edges_sobel,edges_prewitt},'Size',[1 2]);
title('Sobel | Prewitt edges');

saveas(gcf,'01_Sobel_Prewitt.png');

%% 2) Canny detector (multi-stage)

edges_canny = edge(I,'Canny',[0.05 0.2]);

figure;
imshow(edges_canny);
title('Canny edges');

saveas(gcf,'02_Canny_Edges.png');

%% 3) Laplacian of Gaussian (LoG)

edges_log = edge(I,'log');

figure;
imshow(edges_log);
title('Laplacian of Gaussian edges');

saveas(gcf,'03_LoG_Edges.png');

%% 4) Segmentation using Otsu threshold

level = graythresh(I);

BW = imbinarize(I,level);

fprintf('Otsu threshold: %.4f\n',level);

figure;
montage({I,BW},'Size',[1 2]);
title('Original | Otsu threshold binary mask');

saveas(gcf,'04_Otsu_Segmentation.png');

%% Histogram with Otsu threshold

figure;
imhist(I);
hold on;

xline(level,'r','LineWidth',2);

title('Image Histogram with Otsu Threshold');
xlabel('Pixel Intensity');
ylabel('Pixel Count');
legend('Histogram','Otsu Threshold');

hold off;

saveas(gcf,'05_Otsu_Histogram.png');

%% 5) Label and visualize regions

[L,num] = bwlabel(BW);

RGB = label2rgb(L);

figure;
imshow(RGB);
title(['Labeled regions: ',num2str(num)]);

saveas(gcf,'06_Labeled_Regions.png');

fprintf('Number of labeled regions: %d\n',num);

%% 6) Compare all edge detection methods

figure;

subplot(2,2,1);
imshow(edges_sobel);
title('Sobel');

subplot(2,2,2);
imshow(edges_prewitt);
title('Prewitt');

subplot(2,2,3);
imshow(edges_canny);
title('Canny');

subplot(2,2,4);
imshow(edges_log);
title('LoG');

saveas(gcf,'07_Edge_Comparison.png');

%% Edge pixel counts

fprintf('\n--- Edge Detection Results ---\n');

fprintf('Sobel edge pixels: %d\n',nnz(edges_sobel));
fprintf('Prewitt edge pixels: %d\n',nnz(edges_prewitt));
fprintf('Canny edge pixels: %d\n',nnz(edges_canny));
fprintf('LoG edge pixels: %d\n',nnz(edges_log));

fprintf('\nTotal image pixels: %d\n',numel(I));

disp('Lab 5 completed successfully.');
