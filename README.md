# Neuromuscular Signal Processing Study

A 34-participant human subjects study measuring how cognitive load affects grip strength, reaction time, and forearm muscle activation. Participants squeezed a handgrip dynamometer on audio cues, alone (single task) and while completing a Stroop Color Word Test (dual task), while sEMG from the flexor digitorum superficialis and grip force were recorded.

BMED 3110, Georgia Institute of Technology, Spring 2026
Team: Eva Beresin, Grace Boerner, Joshua McNulty, Alexandra Yuan

## How it works

Each trial plays a timeline of tone cues (1000 Hz to start squeezing, 500 Hz to stop) while the DAQ records. Because the audio output has a variable delay, the laptop microphone records the first cue and the scripts compute the latency between when the cue was scheduled and when it was actually heard. That latency is saved in the output filename so cue times can be corrected during analysis.

## Files

| File | Purpose |
|------|---------|
| `run_mvc_trial.m` | Maximum voluntary contraction baseline (squeeze from 2 s to 5 s) |
| `run_protocol_a.m` | 60 s protocol with five squeezes, cue schedule A |
| `run_protocol_b.m` | 60 s protocol with five squeezes, cue schedule B |
| `calibrate_audio_latency.m` | Standalone measurement of speaker to microphone latency, with a plot |
| `preview_stereo_cues.m` | Plays a two-channel cue track (participant cues and a DAQ trigger) without the DAQ |
| `src/run_squeeze_trial.m` | Runs one trial: starts the DAQ, plays cues, measures latency, saves data to Excel |
| `src/build_cue_timeline.m` | Builds the cue audio track |
| `src/measure_onset_delay.m` | Finds the first cue in a microphone recording and returns the delay |

## Hardware

- Handgrip dynamometer
- Three sEMG electrodes, including a ground
- BMED 3110 BioAmp 24 microcontroller
- Two laptops, one for data acquisition and cues and one for the Stroop test

## Running a trial

1. Connect the dynamometer and sEMG electrodes to the BioAmp 24, with the electrodes over the flexor digitorum superficialis of the dominant arm.
2. In MATLAB, add the course `BMED3110ECGEMG` class to the path.
3. Run `run_mvc_trial.m`, `run_protocol_a.m`, or `run_protocol_b.m` from the repository folder in a quiet room.
4. Each run saves `Squeeze_Data_Delay_<latency>ms.xlsx` to the current folder.
