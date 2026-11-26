% 60 s squeeze protocol, cue schedule A. 1000 Hz = start squeezing, 500 Hz = stop.
addpath('src');
cues = [5, 8, 19, 22, 31, 34, 45, 48, 57, 60];
run_squeeze_trial(cues, repmat([1000, 500], 1, 5), 0.5);
