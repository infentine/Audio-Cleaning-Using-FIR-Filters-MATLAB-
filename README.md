# 🎧 Audio Cleaning Using FIR Filters (MATLAB)

A MATLAB-based audio signal processing pipeline that applies four FIR filters to a raw `.wav` file — removing noise, hum, and out-of-band interference — and visualizes the results in both time and frequency domains.

---

## 📌 Overview

This project demonstrates convolution-based digital filtering using the `fir1()` windowing method. It was built as part of a **Signals & Systems** course to bridge the gap between theory (convolution, Fourier transforms) and real, audible results.

Load any `.wav` file → apply 4 filters → hear the difference → inspect the spectra.

---

## 🔧 Filters Implemented

| Filter | Type | Cutoff / Band | Purpose |
|---|---|---|---|
| Notch | Band-stop | 47.5 – 52.5 Hz | Removes 50 Hz power line hum |
| High-Pass | HPF | 80 Hz | Eliminates low-frequency rumble |
| Low-Pass | LPF | 8000 Hz | Suppresses high-frequency noise |
| Band-Pass | BPF | 300 – 3400 Hz | Isolates speech intelligibility range |

All filters are **linear-phase FIR** filters designed using `fir1()` with Hamming windows.

---

## 📁 Output Files

After running the script, four cleaned audio files are saved in the working directory:

```
filtered_notch.wav
filtered_hp.wav
filtered_lp.wav
filtered_bp.wav
```

---

## 📊 Visualization

The script generates a **5×2 subplot figure** showing each signal in:
- **Time Domain** — Amplitude vs. Time (first 2 seconds shown)
- **Frequency Domain** — Magnitude (dB) vs. Frequency (0–10 kHz via FFT)

Signals plotted: Original, Notch, High-Pass, Low-Pass, Band-Pass.

---

## ▶️ How to Run

**Requirements:** MATLAB (R2019b or later recommended), Signal Processing Toolbox

1. Clone or download this repository
2. Open `audio_filter.m` in MATLAB
3. Run the script — a file picker dialog will appear
4. Select any `.wav` audio file
5. The script will:
   - Apply all 4 filters
   - Save the filtered `.wav` files
   - Display the time + frequency domain plots
   - Play the original and band-pass audio sequentially

```matlab
% Just run:
audio_filter.m
```

---

## 🧠 Concepts Covered

- **FIR Filter Design** — `fir1()` with windowing method
- **Convolution-based filtering** — `filter(h, 1, x)` in MATLAB
- **FFT Spectrum Analysis** — `fft()` with zero-padding to next power of 2
- **Normalization** — Preventing clipping via peak scaling
- **Frequency-domain interpretation** — Visualizing filter effects in dB

> Key insight: Convolution in the time domain ≡ Multiplication in the frequency domain.

---

## 📷 Sample Output

> *(Add a screenshot of your subplot figure here)*

---

## 🗂️ File Structure

```
📦 audio-fir-filter/
 ┣ 📄 audio_filter.m        ← Main MATLAB script
 ┣ 📄 README.md
 ┣ 📄 filtered_notch.wav    ← Generated on run
 ┣ 📄 filtered_hp.wav       ← Generated on run
 ┣ 📄 filtered_lp.wav       ← Generated on run
 ┗ 📄 filtered_bp.wav       ← Generated on run
```

---

## 👤 Author

**Ahmed** — Electrical Engineering Student, FAST NUCES Islamabad  
*Signals & Systems Project — Semester 4*

---

## 📜 License

This project is open-source under the [MIT License](LICENSE).
