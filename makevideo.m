function makevideo(dirstring, maxframenum)
% Make an MP4 video from the saved result images.

outdir = fullfile(dirstring, 'results');
[~, name] = fileparts(dirstring);
video = VideoWriter(fullfile(outdir, [name '.mp4']), 'MPEG-4');
video.FrameRate = 15;
open(video);

for t = 1:maxframenum
    filename = fullfile(outdir, sprintf('out%04d.png', t));
    frame = imread(filename);
    writeVideo(video, frame);
end

close(video);
end
