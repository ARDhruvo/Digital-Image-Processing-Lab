I = imread('input_01.jpg');
[row, col, ch] = size(I);

h = floor(row / 6);
w = floor(col / 6);

K = I;

% Blue strips
K(1:h, :, 1:2) = 0;
K(1:h, :, 3)   = 255;
K(row-h+1:row, :, 1:2) = 0;
K(row-h+1:row, :, 3)   = 255;

% Black strips
K(:, 1:w, :) = 0;
K(:, col-w+1:col, :) = 0;

figure;
imshow(K);
imwrite(K, 'output_01.png');