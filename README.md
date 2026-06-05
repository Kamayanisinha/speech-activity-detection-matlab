# Speech Activity Detection System

## Overview

This project implements a Speech Activity Detection (SAD) system in MATLAB using signal processing techniques. The system analyzes an audio signal and identifies speech regions based on Short-Time Energy (STE) and Zero-Crossing Rate (ZCR).

## Features

* Audio signal preprocessing and normalization
* Frame-based signal segmentation
* Short-Time Energy (STE) calculation
* Zero-Crossing Rate (ZCR) calculation
* Speech and non-speech classification using thresholding
* Visualization of waveform, energy, and ZCR
* Speech percentage estimation

## Technologies Used

* MATLAB
* Digital Signal Processing (DSP)
* Audio Signal Analysis

## Methodology

1. Load an audio file (`sample.wav`)
2. Divide the signal into 20 ms frames
3. Compute:

   * Short-Time Energy (STE)
   * Zero-Crossing Rate (ZCR)
4. Apply energy and ZCR thresholds
5. Classify frames as speech or non-speech
6. Visualize results using MATLAB plots

## Output

The program generates:

* Input audio waveform
* Short-Time Energy graph
* Zero-Crossing Rate graph
* Percentage of speech detected in the audio signal

## How to Run

1. Open MATLAB
2. Place `speech_activity_detection.m` and `sample.wav` in the same folder
3. Run the script
4. View the generated plots and detection results

## Author

Kamayani Sinha
