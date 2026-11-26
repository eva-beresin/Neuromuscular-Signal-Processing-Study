% Play a two-channel cue track without the DAQ. Channel 1 is the participant
% cue (1000 Hz start, 500 Hz stop) and channel 2 is a constant 1000 Hz trigger.
addpath('src');
fs = 44100;
audio = build_cue_timeline([2, 5], [1000, 500], fs, 1.0, 0.5, 2);
playblocking(audioplayer(audio, fs));
