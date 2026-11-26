function audio = build_cue_timeline(timestamps_sec, frequencies_hz, fs, beep_duration, tail_sec, n_channels)
%BUILD_CUE_TIMELINE Build an audio track of Hann-windowed tone cues.
%   audio = BUILD_CUE_TIMELINE(timestamps_sec, frequencies_hz, fs, beep_duration, tail_sec)
%   returns a mono track with one tone at each timestamp. 1000 Hz cues tell
%   the participant to start squeezing and 500 Hz cues tell them to stop.
%
%   With n_channels = 2, channel 1 carries the participant cues and channel 2
%   carries a constant 1000 Hz trigger at the same times for the DAQ.

if nargin < 6
    n_channels = 1;
end
assert(numel(timestamps_sec) == numel(frequencies_hz), ...
    'timestamps_sec and frequencies_hz must be the same length.');

total_duration = max(timestamps_sec) + beep_duration + tail_sec;
audio = zeros(round(total_duration * fs), n_channels);
t = (0:1/fs:beep_duration)';
window = hann(numel(t));   % taper each tone to avoid clicks

for i = 1:numel(timestamps_sec)
    idx = round(timestamps_sec(i) * fs) + (1:numel(t));
    audio(idx, 1) = audio(idx, 1) + sin(2*pi*frequencies_hz(i)*t) .* window;
    if n_channels == 2
        audio(idx, 2) = audio(idx, 2) + sin(2*pi*1000*t) .* window;
    end
end

peak = max(abs(audio(:)));
if peak > 1
    audio = audio / peak;
end
end
