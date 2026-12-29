% ==============================================================================
%  IMAGE MANIPULATION TEMPLATE
%  CSE 4228 Digital Image Processing Lab (Lab Manuals 1-2, Assignments A1 and B1)
%
%  HOW TO USE IT
%    1. Put your pictures in the same folder as this file.
%    2. Write their names in section 0, click inside it and press Ctrl+Enter.
%    3. Click inside any other section and press Ctrl+Enter to see its result.
%    Section 0 + one other section = a complete program for a new file.
%    Lines like "% K = ..." are other versions: remove the % to use one, and put
%    a % in front of the line it replaces.
%
%  EVERY QUESTION IS "WHERE" + "WHAT"
%        K(rows, columns, channels) = what to put there;
%    Section 1   lists of both for boxes         (no loop)
%    Section 2   lists of both for other shapes  (loop over the pixels)
%    Section 3   cut pictures into parts, change them, join them again
%    Sections 4 to 55 are ready-made examples of these three ideas.
%
%  READING A QUESTION
%    1. Is the output as big as the input?  Yes: start with K = I.
%       No: crop, resize or join parts.
%    2. WHERE does something change?  Write down the rows and columns, use floor( ).
%    3. WHAT happens there?  Which channels become 0, 255 or something else?
%    4. Do two areas overlap?  Paint the one on top last.
%
%  NAMES USED IN EVERY SECTION
%    I, I1, I2, I3   input pictures           K       output picture
%    row, col        height, width            i, j    row, column of one pixel
%    r, c            list of rows, columns    h, w    height, width of one part
%    n               how many parts           s       number of the part
%    t               thickness in pixels      g       gray version of I
%    channels        1 = red, 2 = green, 3 = blue
%
%  CONTENTS
%    GENERAL        1 Any box            2 Any shape          3 Split and join
%    PAINT          4 One strip          5 Box in any color   6 Frame
%                   7 Every 2nd strip    8 Color bars         9 Plus sign
%                  10 Keep the center   11 Checkerboard      12 Grid lines
%                  13 Frames in frames  14 Mask
%    CHANNELS      15 Separate R, G, B  16 Keep one          17 Remove one
%                  18 Swap              19 One per strip     20 One per quarter
%                  21 Grayscale         22 Color center, gray around it
%    CUT AND JOIN  23 Crop              24 Swap halves       25 Move quarters
%                  26 Reorder strips    27 Join with a gap   28 Copy a patch
%                  29 Four small copies
%    MOVE PIXELS   30 Flip              31 Transpose         32 Rotate
%                  33 Mirror one half   34 Shift             35 Resize
%                  36 Big pixels
%    PIXEL VALUES  37 Negative          38 Brightness        39 Black and white
%                  40 Change one color  41 Fade              42 Fewer levels
%                  43 Random dots
%    2-3 PICTURES  44 Half and half     45 Strips in turn    46 Checkerboard
%                  47 Small one inside  48 Blend             49 One channel each
%    ASSIGNMENTS   50 A1 Set A          51 A1 Set B
%                  52 B1 Set A          53 B1 Set B
%    PLOTS         54 Histogram         55 Average of every column
%    HELP          Shortcuts, error messages and wrong-looking pictures (at the end)
% ==============================================================================


%% 0. SETUP - run this first
clc; clear; close all;

I1 = imread('peppers.png');          % <- write your own file names here
I2 = imread('pears.png');            %    (these come with the Image Processing Toolbox)
I3 = imread('fabric.png');           %    only one picture? write it 3 times

if size(I1,3) == 1,  I1 = I1(:,:,[1 1 1]);  end      % gray picture -> 3 channels
if size(I2,3) == 1,  I2 = I2(:,:,[1 1 1]);  end
if size(I3,3) == 1,  I3 = I3(:,:,[1 1 1]);  end

[row, col, ch] = size(I1);           % 3 outputs! With only 2, col is 3 times too big
I2 = imresize(I2, [row col]);        % same size as I1. Delete these two lines if
I3 = imresize(I3, [row col]);        % your pictures already have the same size

I = I1;                              % the one-picture sections use I
disp([row col ch])

% Look at a picture:   imtool(I)   or   imfinfo('peppers.png')
% Save a result:       imwrite(K, 'result.png');


%% STOP - pressing Run (F5) ends here, so that 50 windows do not open at once
onlySetup = true;                    % false = run the whole file
if onlySetup
    disp('Setup is done. Click inside a section and press Ctrl+Enter.')
    return
end


% ==============================================================================
%  GENERAL TEMPLATES
% ==============================================================================

%% 1. ANY BOX + ANY EFFECT (no loop)
K = I;
h = floor(row/6);  w = floor(col/6);              % size of a strip
n = 6;  s = 2;                                    % strip number s out of n

r = h+1 : row-h;                                  % WHERE: rows
c = w+1 : col-w;                                  % WHERE: columns
K(r, c, :) = 255 - I(r, c, :);                    % WHAT

figure; imshow(K); title('1. Any box + any effect');

% WHERE - replace the r and c lines with one of these
%   whole picture          r = 1:row;                 c = 1:col;
%   left half              r = 1:row;                 c = 1:floor(col/2);
%   right half             r = 1:row;                 c = floor(col/2)+1:col;
%   top half               r = 1:floor(row/2);        c = 1:col;
%   bottom half            r = floor(row/2)+1:row;    c = 1:col;
%   top left quarter       r = 1:floor(row/2);        c = 1:floor(col/2);
%   top right quarter      r = 1:floor(row/2);        c = floor(col/2)+1:col;
%   bottom left quarter    r = floor(row/2)+1:row;    c = 1:floor(col/2);
%   bottom right quarter   r = floor(row/2)+1:row;    c = floor(col/2)+1:col;
%   left strip             r = 1:row;                 c = 1:w;
%   right strip            r = 1:row;                 c = col-w+1:col;
%   top strip              r = 1:h;                   c = 1:col;
%   bottom strip           r = row-h+1:row;           c = 1:col;
%   left and right strip   r = 1:row;                 c = [1:w, col-w+1:col];
%   top and bottom strip   r = [1:h, row-h+1:row];    c = 1:col;
%   vertical strip s       r = 1:row;                 c = (s-1)*w+1 : s*w;
%   horizontal strip s     r = (s-1)*h+1 : s*h;       c = 1:col;
%   center box             r = h+1:row-h;             c = w+1:col-w;
%   every 2nd row          r = 1:2:row;               c = 1:col;
%
% WHAT - replace the K line with one of these
%   black                  K(r, c, :) = 0;
%   white                  K(r, c, :) = 255;
%   one color              K(r,c,1) = 255;  K(r,c,2) = 255;  K(r,c,3) = 0;
%   red channel only       K(r, c, [2 3]) = 0;
%   green channel only     K(r, c, [1 3]) = 0;
%   blue channel only      K(r, c, [1 2]) = 0;
%   without red            K(r, c, 1) = 0;
%   red and blue swapped   K(r, c, :) = I(r, c, [3 2 1]);
%   gray                   g = uint8(mean(I, 3));  K(r, c, :) = g(r, c, [1 1 1]);
%   negative               K(r, c, :) = 255 - I(r, c, :);
%   brighter               K(r, c, :) = I(r, c, :) + 60;
%   darker                 K(r, c, :) = I(r, c, :) - 60;
%   flipped left-right     K(r, c, :) = I(r, c(end:-1:1), :);
%   flipped up-down        K(r, c, :) = I(r(end:-1:1), c, :);
%   from picture 2         K(r, c, :) = I2(r, c, :);


%% 2. ANY SHAPE + ANY EFFECT (loop over the pixels)
K = I;
h = floor(row/6);  w = floor(col/6);              % size of a strip or square
t = 20;                                           % thickness of a line
ci = row/2;  cj = col/2;                          % center of the picture
rad = min(row, col)/3;                            % radius

for i = 1:row
    for j = 1:col
        if (i-ci)^2 + (j-cj)^2 <= rad^2           % WHERE
            K(i,j,:) = I2(i,j,:);                 % WHAT
        end
    end
end

figure; imshow(K); title('2. Any shape + any effect');

% WHERE - put one of these in the if
%   left strip             j <= w
%   right strip            j > col-w
%   top strip              i <= h
%   bottom strip           i > row-h
%   frame                  i <= t || i > row-t || j <= t || j > col-t
%   center box             i > h && i <= row-h && j > w && j <= col-w
%   plus sign              abs(i-ci) <= t || abs(j-cj) <= t
%   2 opposite quarters    (i <= ci && j <= cj) || (i > ci && j > cj)
%   every 2nd strip        mod(floor((j-1)/w), 2) == 1
%   every 2nd row strip    mod(floor((i-1)/h), 2) == 1
%   checkerboard           mod(floor((i-1)/h) + floor((j-1)/w), 2) == 1
%   grid lines             mod(i, 50) == 0 || mod(j, 50) == 0
%   diagonal \             abs(i/row - j/col) < 0.01
%   diagonal /             abs(i/row + j/col - 1) < 0.01
%   thin \ (square only)   i == j
%   thin / (square only)   i + j == col + 1
%   triangle below \       i/row > j/col
%   triangle above \       i/row < j/col
%   triangle below /       i/row + j/col > 1
%   circle                 (i-ci)^2 + (j-cj)^2 <= rad^2
%   ring                   abs(sqrt((i-ci)^2 + (j-cj)^2) - rad) <= t/2
%   many rings             mod(floor(sqrt((i-ci)^2 + (j-cj)^2)/t), 2) == 1
%   ellipse                ((i-ci)/ci)^2 + ((j-cj)/cj)^2 <= 1
%   diamond                abs(i-ci) + abs(j-cj) <= rad
%   slanted stripes        mod(floor((i+j)/t), 2) == 1
%   wave                   i > ci + t*sin(2*pi*j/100)
%   random pixels          rand < 0.1
%   dark pixels            mean(I(i,j,:)) < 100
%   red pixels             I(i,j,1) > 120 && I(i,j,2) < 90 && I(i,j,3) < 90
%   the outside instead    ~( any of the lines above )
%
% WHAT - put one of these inside the if (and another one after else, if needed)
%   black                  K(i,j,:) = 0;
%   white                  K(i,j,:) = 255;
%   one color              K(i,j,:) = [255 255 0];
%   red channel only       K(i,j,[2 3]) = 0;
%   gray                   K(i,j,:) = mean(I(i,j,:));
%   negative               K(i,j,:) = 255 - I(i,j,:);
%   brighter               K(i,j,:) = I(i,j,:) + 60;
%   flipped left-right     K(i,j,:) = I(i, col-j+1, :);
%   flipped up-down        K(i,j,:) = I(row-i+1, j, :);
%   from picture 2         K(i,j,:) = I2(i,j,:);


%% 3. SPLIT, CHANGE, JOIN
% Number the parts like the assignment sheet:    picture 1    picture 2
%                                                  1  2         5  6
%                                                  3  4         7  8
h = floor(row/2);  w = floor(col/2);

P1 = I1(1:h,     1:w, :);       P2 = I1(1:h,     w+1:2*w, :);
P3 = I1(h+1:2*h, 1:w, :);       P4 = I1(h+1:2*h, w+1:2*w, :);
P5 = I2(1:h,     1:w, :);       P6 = I2(1:h,     w+1:2*w, :);
P7 = I2(h+1:2*h, 1:w, :);       P8 = I2(h+1:2*h, w+1:2*w, :);

% Change the parts that need it
P4(:, :, [2 3]) = 0;                              % red channel only
P5 = 255 - P5;                                    % negative
P8 = P8(:, end:-1:1, :);                          % flipped left-right

% Join: a space puts parts side by side, a semicolon starts the next row
K = [P4 P5; P8 P1];

figure; imshow(K); title('3. Split, change, join');

% OTHER WAYS TO SPLIT
%   left and right half    A = I(:, 1:w, :);  B = I(:, w+1:2*w, :);
%   top and bottom half    A = I(1:h, :, :);  B = I(h+1:2*h, :, :);
%   strip s of n           w = floor(col/n);  A = I(:, (s-1)*w+1 : s*w, :);
%   row strip s of n       h = floor(row/n);  A = I((s-1)*h+1 : s*h, :, :);
% RULES FOR JOINING
%   K = [A B]              side by side: A and B need the same height
%   K = [A; B]             one below the other: A and B need the same width
%   Use 2*w, not col, for the second half. If col is odd, the halves still match.


% ==============================================================================
%  PAINT: put a color on a part of the picture
% ==============================================================================

%% 4. One strip
K = I;
h = floor(row/6);  w = floor(col/6);              % thickness of the strip

K(:, 1:w, :) = 0;                                 % left, black (255 = white)
% K(:, col-w+1:col, :) = 0;                       % right
% K(1:h, :, :) = 0;                               % top
% K(row-h+1:row, :, :) = 0;                       % bottom
% K(:, 2*w+1:3*w, :) = 0;                         % 3rd of 6 vertical strips
% K(2*h+1:3*h, :, :) = 0;                         % 3rd of 6 horizontal strips

figure; imshow(K); title('4. One strip');


%% 5. Box in any color
K = I;
r = floor(row/3)+1 : floor(2*row/3);              % middle third of the rows
c = floor(col/3)+1 : floor(2*col/3);              % middle third of the columns
color = [255 0 0];                                % [R G B]

for ch = 1:3
    K(r, c, ch) = color(ch);
end

figure; imshow(K); title('5. Box in any color');

% red    [255 0 0]      yellow  [255 255 0]      white  [255 255 255]
% green  [0 255 0]      magenta [255 0 255]      gray   [128 128 128]
% blue   [0 0 255]      cyan    [0 255 255]      orange [255 165 0]


%% 6. Frame
K = I;
t = 20;                                           % thickness in pixels

K([1:t, row-t+1:row], :, :) = 0;                  % top and bottom
K(:, [1:t, col-t+1:col], :) = 0;                  % left and right

figure; imshow(K); title('6. Frame');

% Two colors: paint the sides that own the corners last (see section 51).
% Frame around the picture instead of on top of it (K gets bigger):
%     K = uint8(zeros(row+2*t, col+2*t, 3));  K(t+1:t+row, t+1:t+col, :) = I;


%% 7. Every second strip
K = I;
n = 6;                                            % number of strips
w = floor(col/n);

for s = 2:2:n                                     % strips 2, 4, 6 (1:2:n = 1, 3, 5)
    c = (s-1)*w+1 : s*w;                          % columns of strip s
    if s == n
        c = (s-1)*w+1 : col;                      % last strip also takes the leftover
    end
    K(:, c, :) = 0;
end

figure; imshow(K); title('7. Every second strip');

% Horizontal strips:  h = floor(row/n);  r = (s-1)*h+1 : s*h;  K(r, :, :) = 0;


%% 8. Color bars (every strip has its own color)
K = I;
colors = [255 0 0; 255 255 0; 0 255 0; 0 0 255];  % one row [R G B] per strip
n = size(colors, 1);                              % number of strips
w = floor(col/n);
r = 1:floor(row/4);                               % only at the top (1:row = everywhere)

for s = 1:n
    c = (s-1)*w+1 : s*w;
    for ch = 1:3
        K(r, c, ch) = colors(s, ch);
    end
end

figure; imshow(K); title('8. Color bars');


%% 9. Plus sign
K = I;
t = 15;                                           % half of the thickness
ci = floor(row/2);  cj = floor(col/2);            % center

K(ci-t+1 : ci+t, :, :) = 255;                     % horizontal bar
K(:, cj-t+1 : cj+t, :) = 255;                     % vertical bar

figure; imshow(K); title('9. Plus sign');


%% 10. Keep the center, paint everything around it
h = floor(row/6);  w = floor(col/6);
r = h+1 : row-h;                                  % part to keep
c = w+1 : col-w;

K = uint8(zeros(row, col, 3));                    % all black
% K = uint8(255*ones(row, col, 3));               % all white
K(r, c, :) = I(r, c, :);                          % copy the center back

figure; imshow(K); title('10. Keep the center');


%% 11. Checkerboard
K = I;
n = 8;                                            % n x n squares
h = floor(row/n);  w = floor(col/n);

for a = 1:n                                       % a = row of squares
    for b = 1:n                                   % b = column of squares
        if mod(a+b, 2) == 1                       % == 0 starts with a painted square
            r = (a-1)*h+1 : a*h;
            c = (b-1)*w+1 : b*w;
            K(r, c, :) = 0;
        end
    end
end

figure; imshow(K); title('11. Checkerboard');


%% 12. Grid lines
K = I;
n = 50;                                           % distance between the lines

K([n-1:n:row, n:n:row], :, :) = 255;              % horizontal lines, 2 pixels thick
K(:, [n-1:n:col, n:n:col], :) = 255;              % vertical lines, 2 pixels thick

figure; imshow(K); title('12. Grid lines');

% 1 pixel thick:  K(n:n:row, :, :) = 255;  K(:, n:n:col, :) = 255;


%% 13. Frames inside frames
K = I;
t = 20;                                           % thickness of a frame

for s = 0:2:6                                     % frames start 0, 40, 80, 120 px in
    r = s*t+1 : row-s*t;
    c = s*t+1 : col-s*t;
    K(r, c, :) = 0;                               % black box ...
    r = (s+1)*t+1 : row-(s+1)*t;
    c = (s+1)*t+1 : col-(s+1)*t;
    K(r, c, :) = I(r, c, :);                      % ... with the picture put back inside
end

figure; imshow(K); title('13. Frames inside frames');


%% 14. Mask: 1 keeps a pixel, 0 makes it black (Manual 2, sample code 2)
M = mean(I, 3) > 100;                             % keep the bright pixels
% M = eye(row, col);                              % keep the main diagonal
% M = zeros(row, col);  M(1:floor(row/2), :) = 1; % keep the top half
% M = rand(row, col) > 0.5;                       % keep a random half of the pixels

K = I .* uint8(M(:, :, [1 1 1]));                 % .* multiplies pixel by pixel

figure; imshow(K); title('14. Mask');


% ==============================================================================
%  CHANNELS: work with red, green and blue
% ==============================================================================

%% 15. Separate R, G and B (Manual 2, Q.2)
R = I(:,:,1);
G = I(:,:,2);
B = I(:,:,3);

figure; imshow(R); title('15. Red values');       % one channel looks gray
figure; imshow(G); title('15. Green values');
figure; imshow(B); title('15. Blue values');

% Put the three together again
K = uint8(zeros(row, col, 3));
K(:,:,1) = R;
K(:,:,2) = G;
K(:,:,3) = B;


%% 16. Keep one channel (the other two become 0)
K = I;
K(:, :, [2 3]) = 0;                               % red only
% K(:, :, [1 3]) = 0;                             % green only
% K(:, :, [1 2]) = 0;                             % blue only

figure; imshow(K); title('16. Keep one channel');


%% 17. Remove one channel
K = I;
K(:, :, 1) = 0;                                   % without red
% K(:, :, 2) = 0;                                 % without green
% K(:, :, 3) = 0;                                 % without blue

figure; imshow(K); title('17. Remove one channel');


%% 18. Swap channels
K = I(:, :, [3 2 1]);                             % red and blue swapped
% K = I(:, :, [2 1 3]);                           % red and green swapped
% K = I(:, :, [1 3 2]);                           % green and blue swapped
% K = I(:, :, [2 3 1]);                           % all three move by one

figure; imshow(K); title('18. Swap channels');


%% 19. A different channel in each strip
K = I;
w = floor(col/3);
K(:, 1:w,       [2 3]) = 0;                       % strip 1: red only
K(:, w+1:2*w,   [1 3]) = 0;                       % strip 2: green only
K(:, 2*w+1:col, [1 2]) = 0;                       % strip 3: blue only

figure; imshow(K); title('19. A different channel in each strip');


%% 20. A different channel in each quarter
K = I;
h = floor(row/2);  w = floor(col/2);
g = uint8(mean(I, 3));                            % gray picture

K(1:h,     1:w,     [2 3]) = 0;                   % top left: red only
K(1:h,     w+1:col, [1 3]) = 0;                   % top right: green only
K(h+1:row, 1:w,     [1 2]) = 0;                   % bottom left: blue only
K(h+1:row, w+1:col, :) = g(h+1:row, w+1:col, [1 1 1]);      % bottom right: gray

figure; imshow(K); title('20. A different channel in each quarter');


%% 21. Grayscale
K = uint8(mean(I, 3));                            % average of R, G and B, one channel
% K = uint8(0.299*double(I(:,:,1)) + 0.587*double(I(:,:,2)) + 0.114*double(I(:,:,3)));
%     ^ the weights that rgb2gray uses

figure; imshow(K); title('21. Grayscale');

% To put it back into a color picture you need 3 channels:  K = K(:,:,[1 1 1]);


%% 22. Color in the center, gray around it
h = floor(row/4);  w = floor(col/4);
r = h+1 : row-h;                                  % box that stays in color
c = w+1 : col-w;

g = uint8(mean(I, 3));
K = g(:, :, [1 1 1]);                             % gray picture with 3 channels
K(r, c, :) = I(r, c, :);

figure; imshow(K); title('22. Color in the center');


% ==============================================================================
%  CUT AND JOIN: take parts out and put them together
% ==============================================================================

%% 23. Crop
r = floor(row/4)+1 : floor(3*row/4);              % rows to keep
c = floor(col/4)+1 : floor(3*col/4);              % columns to keep
K = I(r, c, :);

figure; imshow(K); title('23. Crop');

% Cut the middle out and close the gap:
%     w = floor(col/3);  K = [I(:, 1:w, :) I(:, 2*w+1:col, :)];


%% 24. Swap the halves
h = floor(row/2);  w = floor(col/2);

K = [I(:, w+1:2*w, :) I(:, 1:w, :)];              % left <-> right
% K = [I(h+1:2*h, :, :); I(1:h, :, :)];           % top <-> bottom

figure; imshow(K); title('24. Swap the halves');


%% 25. Move the quarters
h = floor(row/2);  w = floor(col/2);
P1 = I(1:h,     1:w, :);        P2 = I(1:h,     w+1:2*w, :);
P3 = I(h+1:2*h, 1:w, :);        P4 = I(h+1:2*h, w+1:2*w, :);

K = [P4 P3; P2 P1];                               % opposite quarters swapped
% K = [P3 P1; P4 P2];                             % every quarter moves one step clockwise

figure; imshow(K); title('25. Move the quarters');


%% 26. Strips in a new order
order = [3 1 4 2];                                % old strip 3 comes first, then 1 ...
n = size(order, 2);
w = floor(col/n);
K = uint8(zeros(row, n*w, 3));

for s = 1:n
    old = (order(s)-1)*w+1 : order(s)*w;          % where the strip was
    new = (s-1)*w+1 : s*w;                        % where it goes
    K(:, new, :) = I(:, old, :);
end

figure; imshow(K); title('26. Strips in a new order');


%% 27. Join with a gap
w = floor(col/2);
gap = uint8(255*ones(row, 20, 3));                % white strip, 20 pixels wide
K = [I(:, 1:w, :) gap I(:, w+1:2*w, :)];

figure; imshow(K); title('27. Join with a gap');


%% 28. Copy a patch to another place
K = I;
h = floor(row/3);  w = floor(col/3);
P = I(h+1:2*h, w+1:2*w, :);                       % patch: the middle

K(1:h, 1:w, :) = P;                               % paste: top left (same size!)
% K(row-h+1:row, col-w+1:col, :) = P;             % paste: bottom right

figure; imshow(K); title('28. Copy a patch');

% Cut instead of copy: also paint the old place,  K(h+1:2*h, w+1:2*w, :) = 0;


%% 29. Four small copies: original, red, green, blue
S = I(1:2:end, 1:2:end, :);                       % half the height and width
A = S;
B = S;  B(:, :, [2 3]) = 0;                       % red only
C = S;  C(:, :, [1 3]) = 0;                       % green only
D = S;  D(:, :, [1 2]) = 0;                       % blue only

K = [A B; C D];
% K = [S S; S S];                                 % the same copy 4 times

figure; imshow(K); title('29. Four small copies');


% ==============================================================================
%  MOVE PIXELS: same pixels, new places
% ==============================================================================

%% 30. Flip
K = I(:, end:-1:1, :);                            % left <-> right
% K = I(end:-1:1, :, :);                          % upside down
% K = I(end:-1:1, end:-1:1, :);                   % both = rotated by 180 degrees

figure; imshow(K); title('30. Flip');

% Inside a loop:  K(i,j,:) = I(i, col-j+1, :);


%% 31. Transpose: rows become columns (Manual 2, Q.1)
K = uint8(zeros(col, row, 3));                    % height and width change places

for i = 1:row
    for j = 1:col
        K(j,i,:) = I(i,j,:);
    end
end

figure; imshow(K); title('31. Transpose');

% Without the pixel loop:   for ch = 1:3,  K(:,:,ch) = I(:,:,ch)';  end
% Gray picture:             K = I';       (does not work on a color picture)


%% 32. Rotate by 90 degrees
T = uint8(zeros(col, row, 3));
for ch = 1:3
    T(:,:,ch) = I(:,:,ch)';                       % transpose first ...
end

K = T(:, end:-1:1, :);                            % ... then flip: clockwise
% K = T(end:-1:1, :, :);                          % counter-clockwise

figure; imshow(K); title('32. Rotate');


%% 33. Mirror one half onto the other
K = I;
h = floor(row/2);  w = floor(col/2);

K(:, col-w+1:col, :) = I(:, w:-1:1, :);           % left half -> right
% K(:, 1:w, :) = I(:, col:-1:col-w+1, :);         % right half -> left
% K(row-h+1:row, :, :) = I(h:-1:1, :, :);         % top half -> bottom
% K(1:h, :, :) = I(row:-1:row-h+1, :, :);         % bottom half -> top

figure; imshow(K); title('33. Mirror one half');


%% 34. Shift
d = floor(col/4);                                 % how far

K = [I(:, col-d+1:col, :) I(:, 1:col-d, :)];      % to the right, wraps around
% K = [I(:, d+1:col, :) I(:, 1:d, :)];            % to the left, wraps around
% K = [I(row-d+1:row, :, :); I(1:row-d, :, :)];   % down, wraps around
% K = [uint8(zeros(row, d, 3)) I(:, 1:col-d, :)]; % to the right, black behind it

figure; imshow(K); title('34. Shift');


%% 35. Resize (smaller, bigger or stretched)
newRow = floor(row/2);                            % any size you like
newCol = col;
r = ceil((1:newRow) * row/newRow);                % old row for every new row
c = ceil((1:newCol) * col/newCol);                % old column for every new column

K = I(r, c, :);
% K = I(1:2:end, 1:2:end, :);                     % half size, the short way

figure; imshow(K); title('35. Resize');


%% 36. Big pixels
n = 16;                                           % size of one big pixel
r = floor((0:row-1)/n)*n + 1;                     % 1 1 1 ... 17 17 17 ... 33 33 33
c = floor((0:col-1)/n)*n + 1;
K = I(r, c, :);

figure; imshow(K); title('36. Big pixels');


% ==============================================================================
%  PIXEL VALUES: change the color itself
%  uint8 stops at 0 and 255 by itself: 200 + 100 = 255, 50 - 100 = 0
% ==============================================================================

%% 37. Negative
K = 255 - I;

figure; imshow(K); title('37. Negative');


%% 38. Brightness and contrast
K = I + 60;                                       % brighter
% K = I - 60;                                     % darker
% K = I * 1.5;                                    % brighter, light areas change more
% K = uint8((double(I) - 128)*1.5 + 128);         % more contrast (0.5 = less)
% K = I;  K(:,:,1) = I(:,:,1) + 60;               % only more red

figure; imshow(K); title('38. Brightness');


%% 39. Black and white
g = mean(I, 3);                                   % gray value of every pixel
K = uint8(zeros(row, col));                       % start all black

for i = 1:row
    for j = 1:col
        if g(i,j) > 100                           % limit between black and white
            K(i,j) = 255;
        end
    end
end

figure; imshow(K); title('39. Black and white');

% Without a loop:  K = uint8(g > 100) * 255;


%% 40. Change one color (red things become blue)
K = I;
for i = 1:row
    for j = 1:col
        R = I(i,j,1);  G = I(i,j,2);  B = I(i,j,3);
        if R > 120 && G < 90 && B < 90            % "red": high R, low G and B
            K(i,j,:) = [B G R];                   % red and blue change places
        end
    end
end

figure; imshow(K); title('40. Change one color');

% Keep only the red things in color:  put ~( ) around the condition and use
%     K(i,j,:) = mean(I(i,j,:));
% imtool(I) shows the values of the color you are looking for.


%% 41. Fade
K = I;
for j = 1:col
    K(:, j, :) = I(:, j, :) * (j/col);            % black at the left -> normal at the right
end

figure; imshow(K); title('41. Fade');

% From top to bottom:  for i = 1:row,  K(i,:,:) = I(i,:,:) * (i/row);  end


%% 42. Fewer levels
n = 4;                                            % levels per channel instead of 256
step = 256/n;
K = uint8(floor(double(I)/step) * step);          % double: uint8 division would round

figure; imshow(K); title('42. Fewer levels');


%% 43. Random dots
K = I;
N = rand(row, col);                               % one random number 0..1 per pixel
for i = 1:row
    for j = 1:col
        if N(i,j) < 0.03
            K(i,j,:) = 0;                         % 3 percent black dots
        elseif N(i,j) > 0.97
            K(i,j,:) = 255;                       % 3 percent white dots
        end
    end
end

figure; imshow(K); title('43. Random dots');


% ==============================================================================
%  TWO OR THREE PICTURES (all must have the same size, see section 0)
% ==============================================================================

%% 44. Half and half
h = floor(row/2);  w = floor(col/2);

K = I1;
K(:, w+1:col, :) = I2(:, w+1:col, :);             % right half from picture 2
% K(h+1:row, :, :) = I2(h+1:row, :, :);           % bottom half from picture 2

figure; imshow(K); title('44. Half and half');


%% 45. Strips from two pictures in turn
K = I1;
n = 6;
w = floor(col/n);
for s = 2:2:n                                     % strips 2, 4, 6 from picture 2
    c = (s-1)*w+1 : s*w;
    K(:, c, :) = I2(:, c, :);
end

figure; imshow(K); title('45. Strips in turn');


%% 46. Checkerboard of two pictures
K = I1;
n = 4;                                            % n x n squares
h = floor(row/n);  w = floor(col/n);
for a = 1:n
    for b = 1:n
        if mod(a+b, 2) == 1
            r = (a-1)*h+1 : a*h;
            c = (b-1)*w+1 : b*w;
            K(r, c, :) = I2(r, c, :);
        end
    end
end

figure; imshow(K); title('46. Checkerboard of two pictures');


%% 47. Small picture inside a big one
K = I1;
S = I2(1:3:end, 1:3:end, :);                      % picture 2, a third of the size
[h, w, ch] = size(S);
m = 20;                                           % distance from the edge

K(m+1 : m+h, col-m-w+1 : col-m, :) = S;           % top right
% K(m+1 : m+h, m+1 : m+w, :) = S;                 % top left
% K(row-m-h+1 : row-m, m+1 : m+w, :) = S;         % bottom left
% K(row-m-h+1 : row-m, col-m-w+1 : col-m, :) = S; % bottom right

figure; imshow(K); title('47. Small picture inside');


%% 48. Blend two pictures
a = 0.5;                                          % share of picture 1 (0..1)
K = uint8(a*double(I1) + (1-a)*double(I2));

figure; imshow(K); title('48. Blend');

% Not (I1 + I2)/2: the sum stops at 255 before it is divided.


%% 49. One channel from each picture
K = uint8(zeros(row, col, 3));
K(:,:,1) = I1(:,:,1);                             % red values of picture 1
K(:,:,2) = I2(:,:,2);                             % green values of picture 2
K(:,:,3) = I3(:,:,3);                             % blue values of picture 3

figure; imshow(K); title('49. One channel from each picture');


% ==============================================================================
%  THE ASSIGNMENTS, SOLVED
% ==============================================================================

%% 50. A1 Set A - black strips and a red band
K = I;
h = floor(row/5);  w = floor(col/6);

K(:, w+1:2*w,   :) = 0;                           % strip 2
K(:, 3*w+1:4*w, :) = 0;                           % strip 4
K(:, 5*w+1:col, :) = 0;                           % strip 6, up to the edge

K(2*h+1:3*h, :, 1)     = 255;                     % red band: last, so it is on top
K(2*h+1:3*h, :, [2 3]) = 0;

figure; imshow(K); title('50. A1 Set A');

% With a loop: same h and w, start with K = I, then for i = 1:row, j = 1:col
%     if i > 2*h && i <= 3*h
%         K(i,j,:) = [255 0 0];
%     elseif mod(floor((j-1)/w), 2) == 1 || j > 5*w
%         K(i,j,:) = 0;
%     end


%% 51. A1 Set B - blue top and bottom, black sides
K = I;
h = floor(row/6);  w = floor(col/6);

K([1:h, row-h+1:row], :, [1 2]) = 0;              % blue: red and green off ...
K([1:h, row-h+1:row], :, 3)     = 255;            % ... blue full
K(:, [1:w, col-w+1:col], :)     = 0;              % black: last, so it owns the corners

figure; imshow(K); title('51. A1 Set B');

% With a loop: same h and w, start with K = I, then for i = 1:row, j = 1:col
%     if j <= w || j > col-w
%         K(i,j,:) = 0;
%     elseif i <= h || i > row-h
%         K(i,j,:) = [0 0 255];
%     end


%% 52. B1 Set A - quarters of two pictures, red and green
h = floor(row/2);  w = floor(col/2);

P1 = I1(1:h,     1:w, :);                         % picture 1, top left
P4 = I1(h+1:2*h, w+1:2*w, :);                     % picture 1, bottom right
P6 = I2(1:h,     w+1:2*w, :);                     % picture 2, top right
P7 = I2(h+1:2*h, 1:w, :);                         % picture 2, bottom left

P1(:, :, [2 3]) = 0;   P4(:, :, [2 3]) = 0;       % picture 1: red channel only
P6(:, :, [1 3]) = 0;   P7(:, :, [1 3]) = 0;       % picture 2: green channel only

K = [P1 P6; P7 P4];

figure; imshow(K); title('52. B1 Set A');

% With a loop: same h and w, start with K = uint8(zeros(2*h, 2*w, 3)), then
% for i = 1:2*h, j = 1:2*w
%     if (i <= h && j <= w) || (i > h && j > w)
%         K(i,j,1) = I1(i,j,1);
%     else
%         K(i,j,2) = I2(i,j,2);
%     end


%% 53. B1 Set B - left halves of three pictures, red, green and blue
w = floor(col/2);

P1 = I1(:, 1:w, :);                               % left half of each picture
P3 = I2(:, 1:w, :);
P5 = I3(:, 1:w, :);

P1(:, :, [2 3]) = 0;                              % red channel only
P3(:, :, [1 3]) = 0;                              % green channel only
P5(:, :, [1 2]) = 0;                              % blue channel only

K = [P1 P3 P5];

figure; imshow(K); title('53. B1 Set B');

% With a loop: same w, start with K = uint8(zeros(row, 3*w, 3)), then
% for i = 1:row, j = 1:w
%     K(i, j,     1) = I1(i,j,1);
%     K(i, w+j,   2) = I2(i,j,2);
%     K(i, 2*w+j, 3) = I3(i,j,3);


% ==============================================================================
%  PLOTS: numbers from a picture (Manual 1)
% ==============================================================================

%% 54. Histogram: how many pixels have each gray value
g = uint8(mean(I, 3));
H = zeros(1, 256);                                % one counter for each value 0..255

for i = 1:row
    for j = 1:col
        v = double(g(i,j));                       % double: in uint8, 255 + 1 is 255
        H(v+1) = H(v+1) + 1;                      % value 0 goes into counter 1
    end
end

figure; bar(0:255, H); title('54. Histogram');


%% 55. Average brightness of every column
g = mean(I, 3);
m = mean(g);                                      % one average per column
% m = mean(g, 2)';                                % one average per row

figure; plot(m, '.-b'); grid on; title('55. Average of every column');


% ==============================================================================
%  SHORTCUTS THAT ARE NOT IN THE MANUALS (ask if you may use them)
%    rgb2gray(I)              grayscale
%    imresize(I, [300 400])   new height and width
%    imrotate(I, 90)          rotate counter-clockwise
%    permute(I, [2 1 3])      transpose a color picture
%    cat(3, R, G, B)          put three channels together
%    circshift(I, [0 50])     shift 50 columns to the right, wraps around
%    repmat(I, 2, 2)          repeat the picture 2 x 2
%    subplot(1, 2, 1)         several pictures in one window
%
%  ERROR MESSAGES
%    "Unable to perform assignment because the size of the left side is ..."
%    "Subscripted assignment dimension mismatch"                       (older MATLAB)
%        The place and the part are not the same size. Count: 1:w has w columns,
%        but col-w:col has w+1. Use col-w+1:col.
%    "Dimensions of arrays being concatenated are not consistent"
%        [A B] needs the same height, [A; B] the same width.
%    "Index in position 2 exceeds array bounds"        (1 = rows, 2 = columns)
%        Rows and columns are swapped, or a strip runs past the edge.
%    "Array indices must be positive integers or logical values"
%    "Subscript indices must either be real positive integers or logicals"  (older)
%        An index is 0 or a fraction. Start at 1 and use floor( ).
%    "Integers can only be combined with integers of the same class, or scalar doubles"
%        A uint8 picture meets a double matrix. Calculate with double( ) and turn
%        the result into uint8( ).
%    "Transpose on ND array is not defined" or "TRANSPOSE does not support N-D arrays"
%        ' works on one channel at a time: I(:,:,1)'
%    imread cannot find the file
%        Wrong folder, or a different ending (.jpg, .jpeg, .png).
%
%  THE PICTURE LOOKS WRONG
%    Almost all white      K is double. Start with uint8(zeros(row, col, 3)).
%    Tinted, not pure red  Green and blue still have their old values. Set them to 0.
%    Wrong color on top    The last line wins. Paint the top layer last.
%    Thin line at the edge floor left a few pixels over. Let the last strip end at
%                          col (or row).
% ==============================================================================
