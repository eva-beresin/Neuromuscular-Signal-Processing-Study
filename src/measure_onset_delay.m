function delay_ms = measure_onset_delay(recording, fs, expected_onset_sec, threshold_frac)
%MEASURE_ONSET_DELAY Latency between a programmed tone and when the mic heard it.
%   delay_ms = MEASURE_ONSET_DELAY(recording, fs, expected_onset_sec, threshold_frac)
%   finds the first sample whose amplitude exceeds threshold_frac of the peak
%   and returns how far it lands after expected_onset_sec, in milliseconds.

[~, onset_idx] = max(abs(recording) > threshold_frac * max(abs(recording)));
delay_ms = (onset_idx / fs - expected_onset_sec) * 1000;
end
