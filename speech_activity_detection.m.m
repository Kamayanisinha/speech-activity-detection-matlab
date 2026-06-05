 clc;
clear;
close all;


if ~isfile('sample.wav')
    disp('sample.wav not found. Using built-in audio (Handel).');
    load handel;
    audiowrite('sample.wav', y, Fs);
end

[x, fs] = audioread('sample.wav');
x = x(:,1);
x = x / max(abs(x));

frame_len = round(0.02 * fs);
num_frames = floor(length(x)/frame_len);

for i = 1:num_frames
    frame = x((i-1)*frame_len + 1 : i*frame_len);
    energy(i) = sum(frame.^2);
    zcr(i) = sum(abs(diff(sign(frame)))) / (2*frame_len);
end

E_th = 0.02;
Z_th = 0.15;

for i = 1:num_frames
    if (energy(i) > E_th && zcr(i) < Z_th)
        decision(i) = 1;
    else
        decision(i) = 0;
    end
end

t = (1:num_frames) * frame_len / fs;

figure;
subplot(3,1,1);
plot((1:length(x))/fs, x);
title('Input Audio Signal');
xlabel('Time (s)'); ylabel('Amplitude');

subplot(3,1,2);
plot(t, energy, 'r');
title('Short-Time Energy');
xlabel('Time (s)'); ylabel('Energy');

subplot(3,1,3);
plot(t, zcr, 'b');
title('Zero-Crossing Rate');
xlabel('Time (s)'); ylabel('ZCR');

speech_percent = (sum(decision)/num_frames) * 100;
fprintf('Speech detected in %.2f%% of the audio signal.\n', speech_percent);
