% 60 s squeeze protocol, cue schedule B. 1000 Hz = start squeezing, 500 Hz = stop.
addpath('src');
cues = [3, 6, 16, 19, 27, 30, 39, 42, 54, 57];
run_squeeze_trial(cues, repmat([1000, 500], 1, 5), 0.5);
