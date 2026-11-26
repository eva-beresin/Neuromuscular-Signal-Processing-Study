% Measure the delay between issuing play() and the speaker output reaching the mic.
addpath('src');

fs = 44100;
t = (0:1/fs:0.1)';
player = audioplayer(sin(2*pi*1000*t) .* hann(numel(t)), fs);
mic = audiorecorder(fs, 16, 1);

disp('Keep the room quiet. Starting in 3 s...');
pause(3);
record(mic);
pause(1);                      % let the microphone settle
start_sample = mic.CurrentSample;
play(player);
pause(0.5);
stop(mic);

recording = getaudiodata(mic);
recording = recording(start_sample:end);
delay_ms = measure_onset_delay(recording, fs, 0, 0.5);
fprintf('Audio latency: %.1f ms\n', delay_ms);

figure;
plot((0:numel(recording)-1) / fs * 1000, recording);
xline(delay_ms, 'r', 'Onset', 'LineWidth', 2);
xlim([0, delay_ms + 50]);
xlabel('Time after play() (ms)');
ylabel('Microphone amplitude');
title(sprintf('Audio latency: %.1f ms', delay_ms));
grid on;
