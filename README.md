# 5-Band Audio Equalizer (MATLAB + Simulink)

Splits an audio signal into five frequency bands with Butterworth filters, applies a gain to each band and recombines them. The design is in a MATLAB script and implemented as a Simulink model.

> Complex Engineering Problem for *Digital Signal Processing (EE441)* at GIKI, Fall 2023. Team project.

| Band | Range | Filter |
|---|---|---|
| Bass | < 250 Hz | 10th-order Butterworth low-pass |
| Lower midrange | 250 Hz – 1 kHz | 10th-order Butterworth band-pass |
| Upper midrange | 1 – 4 kHz | 10th-order Butterworth band-pass |
| Presence | 4 – 8 kHz | 10th-order Butterworth band-pass |
| Brilliance | 8 – 19 kHz | 10th-order Butterworth band-pass |

Sampling rate: 44.1 kHz.

![Input vs output spectrum](images/output_spectrum.png)

## Files

| Path | What it is |
|---|---|
| `matlab/equalizer.m` | Designs the five filters and plots magnitude, phase and pole-zero for each |
| `simulink/equalizer_model.slx` | Simulink model: input → five filter branches with gain blocks → sum → output |
| `docs/report.pdf` | Report: specs, filter calculations, frequency responses, spectrum tests |

## Run

Put a WAV file named `input.wav` next to `equalizer.m` and run it in MATLAB (Signal Processing Toolbox needed). To hear the result, open the Simulink model, set the gains, and run.

The report shows each band's response with `freqz`, checks the band edges and attenuation against the spec, and compares input and output spectra with the bands boosted or cut.

**Tools:** MATLAB, Simulink, Signal Processing Toolbox
