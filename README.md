# DSP-CEA: Audio-Based Language Detection (MATLAB)

<p align="center">
  <img src="https://img.shields.io/badge/MATLAB-R2022%2B-0076A8?style=flat-square&logo=mathworks&logoColor=white" alt="MATLAB" />
  <img src="https://img.shields.io/badge/Domain-Digital%20Signal%20Processing-0284C7?style=flat-square" alt="DSP" />
  <img src="https://img.shields.io/badge/License-MIT-green?style=flat-square" alt="MIT License" />
</p>

An audio-based **English vs. French language detection** pipeline built in **MATLAB** using Digital Signal Processing (DSP) techniques. The project loads speech recordings, extracts signal features, applies convolution-based processing, and classifies the spoken language.

---

## Pipeline Overview

```text
Audio Input (.wav)
       │
       ▼
  loadAudio.m          ── Load & preprocess speech recordings
       │
       ▼
extractFeatures.m      ── Extract signal-domain features
       │
       ▼
performConvolution.m   ── Convolution-based signal processing
       │
       ▼
 detectLanguage.m      ── Compare & classify language (English / French)
```

---

## Project Structure

```text
DSP-CEA-Language-Detection/
├── DSP_CEA.m                              # Main entry-point script
├── loadAudio.m                            # Audio loading helper
├── extractFeatures.m                      # Feature extraction module
├── performConvolution.m                   # Convolution processing module
├── detectLanguage.m                       # Language classification module
├── english_1_hello_guys_drink_the_tea.wav # English sample 1
├── english_2_the_tea_is_fantastic.wav     # English sample 2
├── french_1_bonjour_buvez_le_the.wav      # French sample 1
├── french_2_le_the_est_fantastique.wav    # French sample 2
├── LICENSE
└── README.md
```

---

## Getting Started

### Requirements
- **MATLAB** R2022a or newer

### How to Run
1. Clone this repository:
   ```bash
   git clone https://github.com/RamishFaraz-007/DSP-CEA-Language-Detection.git
   ```
2. Open MATLAB and set the cloned repository folder as the Current Folder.
3. Run the main script in the MATLAB Command Window:
   ```matlab
   DSP_CEA
   ```

---

## Author

**Ramish Faraz**  
BS Computer Engineering — Air University, Islamabad
