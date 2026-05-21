# MFFD-EUQM: Multi-Domain Feature Fusion with Explainability for Audio Deepfake Detection

## 🔒 Patent Notice

**This project is protected under Indian Patent Law and is officially patented by the Government of India.**

- **Patent Application**: IPR0002610P
- **Patent Status**: Indian Patent Filed
- **Patent Holder**: Government of India (Represented by NIT Trichy)
- **Filing Date**: 2025
- **Patent Type**: Invention Disclosure Format (IDF) - Category B

---

## 👥 Inventors

This work is credited to the following inventors:

1. **Dr. Mohanasundaram Ranganathan** - Principal Investigator
2. **Pranav Rayban** - Research Scholar & Lead Developer
3. **Ajitesh Sharma** - Co-Researcher
4. **Hansaj** - Co-Researcher

**Affiliation**: National Institute of Technology (NIT) Trichy, India

---

## 📋 Overview

**MFFD-EUQM** (Multi-Domain Feature Fusion with Explainability and Uncertainty Quantification Module) is a state-of-the-art deep learning framework for detecting AI-generated audio deepfakes. The system combines three complementary audio representations to achieve near-perfect detection accuracy while maintaining forensic-grade transparency and uncertainty quantification.

### Key Features

✅ **Multi-Domain Feature Extraction**
- Mel spectrograms (2D CNN for phase reconstruction artifacts)
- MFCC + Delta features (BiLSTM for vocal tract patterns)
- Raw waveform (1D CNN for temporal micro-features)

✅ **Adaptive Attention-Based Fusion**
- Multi-head self-attention mechanism
- Dynamic per-sample domain weighting
- 4 attention heads with learnable scalar weights

✅ **Explainability & Uncertainty**
- Monte Carlo Dropout for epistemic uncertainty quantification
- Grad-CAM++ visual heatmaps for forensic evidence
- Three-tier decision protocol for confidence-based routing

✅ **State-of-the-Art Performance**
- **99.54% Accuracy** on test set
- **0.9999 AUC-ROC** (near-perfect discrimination)
- **0.15% Equal Error Rate (EER)** - order of magnitude better than prior art
- **100% Recall** on synthetic audio (zero false negatives)
- **82.5% Accuracy** even at 0 dB SNR (extreme noise)

---

## 📊 Dataset Information

### Training Dataset Composition

**Total Samples**: 2,874 audio recordings  
**Stratified Split**: 
- Training: 70% (2,012 samples)
- Validation: 15% (430 samples)
- Test: 15% (432 samples)

### Authentic Speech Sources

| Source | Samples | Speakers | Details |
|--------|---------|----------|---------|
| **LibriSpeech** | ~1,300 | 350 | Diverse demographics, public domain audiobooks |
| **VCTK (Voice Cloning Toolkit)** | ~600 | 109 | English speakers, high-quality recordings |
| **Laboratory Recordings** | ~374 | Various | Custom high-fidelity recordings |
| **Total Genuine** | 2,274 | 459+ | 79.1% of dataset |

### Synthetic Audio Sources

| Vocoder/Method | Samples | Type | Details |
|----------------|---------|------|---------|
| **WaveGlow** | ~150 | Neural Vocoder | Flow-based generative model |
| **HiFi-GAN** | ~150 | Neural Vocoder | GAN-based high-fidelity synthesis |
| **WaveNet** | ~150 | Neural Vocoder | Autoregressive generative model |
| **Glow-TTS** | ~150 | Text-to-Speech | Monotonic alignment search TTS |
| **Total Synthetic** | 600 | AI-Generated | 20.9% of dataset |

### Dataset Characteristics

- **Audio Format**: 24,000 Hz mono WAV (preprocessed to 16 kHz)
- **Average Duration**: 5.97 seconds per sample (normalized to 4.0 seconds)
- **Preprocessing Pipeline**:
  1. Resampling to 16,000 Hz (telecommunications standard)
  2. Stereo to mono downmixing
  3. Duration normalization (center-crop or zero-pad to 4.0 seconds)
  4. Peak amplitude normalization to [-1, 1]
  5. Silence trimming (30 dB threshold)

- **Data Augmentation** (training only, 50% probability):
  - Time stretching (0.9× to 1.1× speed)
  - Pitch shifting (±2 semitones)
  - Noise injection (Additive white noise, SNR 20-40 dB)
  - Volume perturbation (±6 dB)

- **Speaker-Level Stratification**: No speaker appears in multiple splits (prevents identity leakage)
- **Vocoder Distribution**: All synthesis methods represented in train, validation, and test sets

---

## 🏗️ Architecture

### System Overview

```
Input Audio (4.0 sec @ 16 kHz)
    ↓
┌───────────────────────────────────────────────┐
│         THREE-BRANCH PARALLEL ENCODER         │
├───────────────────────────────────────────────┤
│ Branch A: Mel Spectrogram    │ Branch B: MFCC       │ Branch C: Raw Waveform
│ 2D CNN (128×125×1)           │ BiLSTM + Attention   │ 1D CNN (64,000 samples)
│ Output: 256-dim embedding    │ Output: 256-dim      │ Output: 256-dim
└───────────────────────────────────────────────┘
    ↓ (3×256 matrix)
┌──────────────────────────────────────────────┐
│  MULTI-HEAD SELF-ATTENTION FUSION (4 heads)  │
│  - Dynamic domain weighting per sample       │
│  - Learnable scalar branch preferences       │
│  - Output: 512-dim fused representation      │
└──────────────────────────────────────────────┘
    ↓
┌──────────────────────────────────────────────┐
│  CLASSIFICATION HEAD WITH EUQM               │
│  - 4 FC layers with dropout (p=0.4)          │
│  - Sigmoid output: forgery probability μ     │
│  - Softplus output: aleatoric uncertainty σ  │
│  - MC Dropout (T=50 stochastic passes)       │
└──────────────────────────────────────────────┘
    ↓
  Output: [Classification, Epistemic Uncertainty, Grad-CAM++ Heatmap]
```

### Model Parameters

- **Total Parameters**: 2,789,492
  - Branch A (Mel CNN): 454,592
  - Branch B (MFCC BiLSTM): 717,296
  - Branch C (Raw Waveform 1D CNN): 655,424
  - Attention Fusion: 133,632
  - Classification Head: 828,548

---

## 📈 Performance Metrics

### Test Set Results (432 samples)

| Metric | Value | Benchmark |
|--------|-------|-----------|
| **Accuracy** | 99.54% | >95% ✅ |
| **AUC-ROC** | 0.9999 | ~0.95 ✅ |
| **Equal Error Rate (EER)** | 0.15% | <1.0% ✅ |
| **Recall (Fake Detection)** | 100.0% | ≥99% ✅ |
| **Precision** | 97.83% | ≥95% ✅ |
| **False Positive Rate** | 0.58% | ≤5% ✅ |
| **Average Precision** | 0.9999 | ≥0.95 ✅ |

### Noise Robustness

| SNR Condition | Accuracy | Status |
|---------------|----------|--------|
| Clean (≥20 dB) | 100.0% | Perfect |
| Moderate (10 dB) | 96.25% | Excellent |
| Heavy (5 dB) | 84.38% | Good |
| Extreme (0 dB) | 82.50% | Acceptable |

### Comparison with Prior Methods

| Method | AUC-ROC | EER (%) | Type |
|--------|---------|---------|------|
| MFCC + GMM (Baseline) | 0.8120 | 8.35 | Traditional |
| LCNN | 0.8765 | 5.06 | Single-Domain CNN |
| RawNet2 | 0.9512 | 4.51 | End-to-End |
| **MFFD-EUQM (Ours)** | **0.9999** | **0.15** | **Multi-Domain Fusion** |

---

## 📁 Project Structure

```
MFFD-EUQM-Github/
├── README.md                          # This file (Complete documentation)
├── LICENSE                            # Apache 2.0 License
├── requirements.txt                   # Python dependencies
├── .gitignore                         # Git ignore rules
│
├── notebooks/
│   └── model.ipynb                    # Complete training & evaluation notebook
│
├── models/
│   ├── audio_spoof_detector.pt        # PyTorch model (recommended) - 19 MB
│   ├── audio_spoof_detector.pth       # PyTorch state dict - 19 MB
│   ├── audio_spoof_detector.h5        # Keras/TensorFlow model - 19 MB
│   └── audio_spoof_detector_summary.txt
│
└── results/
    ├── confusion_matrix.png           # Classification confusion matrix
    ├── roc_curve.png                  # ROC-AUC curve
    ├── precision_recall_curve.png     # Precision-Recall curve
    ├── eer_curve.png                  # Equal Error Rate analysis
    ├── robustness_curve.png           # Noise robustness evaluation
    ├── Fig1.png - Fig13.png           # Comprehensive result figures
    ├── training_history.csv           # Training metrics (loss, accuracy)
    ├── roc_data.csv                   # ROC curve data
    ├── eer_data.csv                   # EER analysis data
    ├── robustness_results.csv         # Noise robustness data
    ├── classification_report.txt      # Detailed per-class metrics
    └── detection_results.json         # Raw prediction outputs
```

---

## 🚀 Quick Start

### 1. Environment Setup

```bash
# Clone the repository
git clone https://github.com/pranavsoftware/MFFD-EUQM-Github.git
cd MFFD-EUQM-Github

# Create virtual environment
python -m venv venv

# Activate virtual environment
# On Windows:
venv\Scripts\activate
# On Linux/Mac:
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt
```

### 2. Run the Notebook

```bash
# Launch Jupyter
jupyter notebook notebooks/model.ipynb

# Or use JupyterLab
jupyter lab notebooks/model.ipynb
```

### 3. Load Pre-trained Model

```python
import torch
import torch.nn as nn

# Load PyTorch model (recommended)
device = torch.device('cuda' if torch.cuda.is_available() else 'cpu')
model = torch.load('models/audio_spoof_detector.pt', map_location=device)
model.eval()

# Or load state dict
state_dict = torch.load('models/audio_spoof_detector.pth', map_location=device)
model.load_state_dict(state_dict)
```

### 4. Make Predictions

```python
import librosa
import numpy as np
import torch

# Load audio file
audio_path = 'path/to/audio.wav'
audio, sr = librosa.load(audio_path, sr=16000, duration=4.0)

# Preprocess (normalize)
audio = audio / np.max(np.abs(audio))

# Convert to tensor
audio_tensor = torch.tensor(audio, dtype=torch.float32).unsqueeze(0).to(device)

# Get prediction
with torch.no_grad():
    output = model(audio_tensor)
    prob = torch.sigmoid(output).item()
    
print(f"Prediction: {'SYNTHETIC' if prob > 0.5 else 'AUTHENTIC'}")
print(f"Confidence: {prob:.4f}")
```

---

## 📦 Dependencies

Install all required packages:

```bash
pip install -r requirements.txt
```

**Key Requirements**:
- PyTorch 2.0.1+
- NumPy 1.24.3+
- Pandas 2.0.3+
- Librosa 0.10.0+
- Scikit-learn 1.3.1+
- Matplotlib 3.7.2+

---

## 🔬 Research Paper

The complete technical details, methodology, and theoretical background are available in:

**"Multi-Domain Feature Fusion with Explainability for Audio Deepfake Detection: A Deep Learning Approach with Uncertainty Quantification"**

- State-of-the-art performance metrics
- Comprehensive ablation study
- Noise robustness analysis
- Attention mechanism visualization
- Grad-CAM++ visual explanations

---

## 📊 Experimental Results

### Key Findings

1. **Multi-Domain Advantage**: Three-branch architecture outperforms single-domain methods by ~11%
2. **Attention Mechanism**: Adaptive fusion improves EER from 1.25% to 0.15% (8× improvement)
3. **Noise Resilience**: Maintains 82.5% accuracy at extreme noise (0 dB SNR)
4. **Uncertainty Quantification**: Three-tier protocol enables confident automated decisions
5. **Visual Explanations**: Grad-CAM++ heatmaps highlight deepfake artifacts for forensic review

### Ablation Study Results

| Architecture | AUC-ROC | Accuracy | EER (%) |
|--------------|---------|----------|---------|
| Mel CNN Only | 0.8923 | 87.50% | 3.42 |
| MFCC BiLSTM Only | 0.8765 | 85.19% | 4.12 |
| Raw Waveform CNN Only | 0.9012 | 88.43% | 3.18 |
| Multi-Domain (No Attention) | 0.9621 | 95.83% | 1.25 |
| **MFFD-EUQM (Full Model)** | **0.9999** | **99.54%** | **0.15** |

---

## 💡 Usage Examples

### Example 1: Batch Processing

```python
import glob
import torch
from tqdm import tqdm

# Load model
model = torch.load('models/audio_spoof_detector.pt', map_location='cuda')
model.eval()

# Process all audio files
audio_files = glob.glob('audio_data/**/*.wav', recursive=True)
results = {}

for audio_file in tqdm(audio_files):
    audio, sr = librosa.load(audio_file, sr=16000, duration=4.0)
    audio = audio / np.max(np.abs(audio))
    audio_tensor = torch.tensor(audio, dtype=torch.float32).unsqueeze(0).cuda()
    
    with torch.no_grad():
        prob = torch.sigmoid(model(audio_tensor)).item()
    
    results[audio_file] = {
        'prediction': 'SYNTHETIC' if prob > 0.5 else 'AUTHENTIC',
        'confidence': prob
    }

# Save results
import json
with open('results.json', 'w') as f:
    json.dump(results, f, indent=2)
```

### Example 2: Uncertainty-Based Filtering

```python
# Three-tier decision protocol
EU_threshold_low = 0.15
EU_threshold_high = 0.40

def classify_with_confidence(audio_path, model, n_stochastic_passes=50):
    audio, sr = librosa.load(audio_path, sr=16000, duration=4.0)
    audio = audio / np.max(np.abs(audio))
    
    predictions = []
    model.train()  # Enable dropout for MC sampling
    
    for _ in range(n_stochastic_passes):
        audio_tensor = torch.tensor(audio, dtype=torch.float32).unsqueeze(0).cuda()
        with torch.no_grad():
            prob = torch.sigmoid(model(audio_tensor)).item()
        predictions.append(prob)
    
    model.eval()
    
    mean_pred = np.mean(predictions)
    epistemic_unc = np.var(predictions)
    
    if epistemic_unc < EU_threshold_low:
        decision = "AUTOMATED: Highly Confident"
    elif epistemic_unc < EU_threshold_high:
        decision = "HUMAN REVIEW: Moderately Uncertain"
    else:
        decision = "FORENSIC AUDIT: Highly Uncertain"
    
    return {
        'prediction': 'SYNTHETIC' if mean_pred > 0.5 else 'AUTHENTIC',
        'confidence': mean_pred,
        'uncertainty': epistemic_unc,
        'decision': decision
    }
```

---

## 📋 Limitations & Future Work

### Current Limitations

1. **Single Seed**: Results from single training run (seed=42); multi-run variance not reported
2. **In-Distribution Performance**: Near-perfect metrics on specific test set; generalization to other vocoders may vary
3. **Dataset Size**: 432-sample test set (smaller than ASVspoof benchmarks)
4. **Cross-Dataset**: Not evaluated on independent datasets (ASVspoof 2019/2021, other benchmarks)

### Future Work

1. **Cross-Lingual Detection**: Support for non-English audio
2. **Real-Time Inference**: Optimize for streaming applications
3. **Adversarial Robustness**: Defense against adaptive attacks
4. **Multi-Language Extension**: Cross-lingual deepfake detection
5. **Mobile Deployment**: Edge device optimization

---

## ⚖️ License & Patent Information

### Code License
This code is licensed under the **Apache License 2.0** - see [LICENSE](LICENSE) file for details.

### Patent Protection
The underlying invention is protected by **Indian Patent IPR0002610P** filed by National Institute of Technology (NIT) Trichy.

**Important**: 
- **Academic Use**: Permitted with proper attribution
- **Commercial Use**: Requires explicit patent license from NIT Trichy
- Contact: ipr@nitt.edu for licensing inquiries

---

## 📞 Contact & Support

**For inquiries regarding:**
- Technical questions
- Model usage
- Dataset information
- Collaboration opportunities

**Contact Information**:
- **Primary Contact**: Pranav Rayban
- **Email**: raybanpranav@gmail.com
- **Institution**: National Institute of Technology (NIT) Trichy
- **Patent Inquiries**: ipr@nitt.edu

---

## 📝 Citation

If you use this work in your research, please cite:

```bibtex
@article{ranganathan2026mffd,
  title={Multi-Domain Feature Fusion with Explainability for Audio Deepfake Detection: A Deep Learning Approach with Uncertainty Quantification},
  author={Ranganathan, Mohanasundaram and Rayban, Pranav and Sharma, Ajitesh and Hansaj},
  journal={International Journal of Machine Learning and Cybernetics},
  year={2026},
  publisher={Springer},
  note={Indian Patent IPR0002610P}
}
```

---

## 🙏 Acknowledgments

This work was supported by:
- National Institute of Technology (NIT) Trichy
- Government of India - Patent Protection Program
- Research community for invaluable feedback

---

## ✅ Quick Reference

### Model Files
- **PyTorch (.pt)**: Recommended for PyTorch users - 19 MB
- **State Dict (.pth)**: For loading into custom PyTorch models - 19 MB
- **Keras/TF (.h5)**: For TensorFlow/Keras users - 19 MB

### Performance Summary
- **Accuracy**: 99.54%
- **AUC-ROC**: 0.9999
- **EER**: 0.15%
- **Fake Recall**: 100%
- **Noise Robustness**: 82.5% @ 0dB SNR

### Inventors & Contributors
- Dr. Mohanasundaram Ranganathan
- Pranav Rayban (Lead Developer)
- Ajitesh Sharma
- Hansaj

---

**Last Updated**: May 2026  
**Repository Status**: Active  
**Patent Status**: IPR0002610P (Filed)  
**Institution**: National Institute of Technology (NIT) Trichy, India
