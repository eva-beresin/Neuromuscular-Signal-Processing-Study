function delay_ms = run_squeeze_trial(timestamps_sec, frequencies_hz, tail_sec)
%RUN_SQUEEZE_TRIAL Play the cue protocol while recording sEMG and grip force.
%   delay_ms = RUN_SQUEEZE_TRIAL(timestamps_sec, frequencies_hz, tail_sec)
%   starts the BMED 3110 ECG/EMG DAQ, plays the cue timeline, measures audio
%   latency from the first cue with the laptop microphone, stops the DAQ, and
%   saves the recorded table to an Excel file named with the measured delay.
%
%   Requires the BMED3110ECGEMG class provided by the course.

fs = 44100;
beep_duration = 1.0;
mic_window_sec = 10;       % only search the first 10 s of the recording
threshold_frac = 0.2;

audio = build_cue_timeline(timestamps_sec, frequencies_hz, fs, beep_duration, tail_sec);
total_duration = size(audio, 1) / fs;
player = audioplayer(audio, fs);
mic = audiorecorder(fs, 16, 1);

daq = BMED3110ECGEMG();
disp('Connecting to the DAQ...');
daq.AutomateGetPorts();    % connect before audio starts so it does not shift cue timing
pause(1.5);

disp('Recording microphone. Keep the room quiet.');
record(mic);
pause(1);
mic_start = max(1, mic.CurrentSample);

play(player);
daq.AutomateRunButton();   % start acquisition with the first cue

% Wait through the first cue. Short pauses keep the live plot updating.
first_cue_sec = timestamps_sec(1);
capture_sec = first_cue_sec + beep_duration + 0.5;
wait_with_gui(capture_sec);

stop(mic);
recording = getaudiodata(mic);
recording = recording(mic_start:end);
recording = recording(1:min(end, mic_window_sec * fs));
delay_ms = measure_onset_delay(recording, fs, first_cue_sec, threshold_frac);
fprintf('Audio latency: %.1f ms\n', delay_ms);

wait_with_gui(total_duration - capture_sec);

disp('Protocol complete. Stopping the DAQ...');
daq.AutomateRunButton();   % second press stops acquisition
pause(2);                  % let the class export ECGEMG_data to the workspace

filename = sprintf('Squeeze_Data_Delay_%.1fms.xlsx', delay_ms);
if evalin('base', 'exist(''ECGEMG_data'', ''var'')')
    writetable(evalin('base', 'ECGEMG_data'), filename);
    fprintf('Saved %s\n', filename);
else
    warning('ECGEMG_data was not found in the workspace. Save the data manually from the DAQ window.');
end
end

function wait_with_gui(duration_sec)
t0 = tic;
while toc(t0) < duration_sec
    pause(0.1);
end
end
