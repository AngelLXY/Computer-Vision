function proj3main(dirstring, maxframenum, abs_diff_threshold, alpha_parameter, gamma_parameter)
% Run four motion detection methods on a sequence of images.

% Use the first frame as the starting background.
I0 = double(rgb2gray(imread(fullfile(dirstring, 'f0001.jpg'))));
B1 = I0;
B2 = I0;
B3 = I0;
B4 = I0;
H = zeros(size(I0));

% Create a folder for the output images.
outdir = fullfile(dirstring, 'results');
if ~exist(outdir, 'dir')
    mkdir(outdir);
end

for t = 1:maxframenum
    % Read the next frame in grayscale.
    filename = fullfile(dirstring, sprintf('f%04d.jpg', t));
    I = double(rgb2gray(imread(filename)));

    % 1. Simple background subtraction.
    M1 = abs(I - B1) > abs_diff_threshold;

    % 2. Simple frame differencing.
    M2 = abs(I - B2) > abs_diff_threshold;

    % 3. Adaptive background subtraction.
    M3 = abs(I - B3) > abs_diff_threshold;

    % 4. Persistent frame differencing.
    M4 = abs(I - B4) > abs_diff_threshold;
    H = max(255 * double(M4), max(H - gamma_parameter, 0));

    % Combine the four results and save the image.
    result = [255 * double(M1), 255 * double(M2); ...
              255 * double(M3), H];
    outname = fullfile(outdir, sprintf('out%04d.png', t));
    imwrite(uint8(result), outname);

    % Update the backgrounds for the next frame.
    B2 = I;
    B3 = alpha_parameter * I + (1 - alpha_parameter) * B3;
    B4 = I;
end
end
