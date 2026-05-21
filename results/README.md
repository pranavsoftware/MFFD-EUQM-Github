# Results Folder

This folder contains all output files and evaluation metrics from the MFFD-EUQM model.

## Contents

### CSV Files (Data & Metrics)
- **classification_report.txt** - Per-class precision, recall, F1-score
- **roc_data.csv** - ROC curve coordinates (FPR vs TPR)
- **eer_data.csv** - Equal Error Rate data points
- **robustness_results.csv** - Noise robustness evaluation at various SNR levels
- **training_history.csv** - Training metrics over epochs (loss, accuracy, AUC)

### JSON Files
- **detection_results.json** - Complete detection results on test set
  - Per-sample predictions
  - Confidence scores
  - Uncertainty estimates
  - Ground truth labels

### Visualization Files (Figures)
The following figures are generated during evaluation:
- **Fig1.png** - Model architecture overview
- **Fig2.png** - Training/validation curves
- **Fig3.png** - Confusion matrix
- **Fig4.png** - Normalized confusion matrix
- **Fig5.png** - ROC curve
- **Fig6.png** - Precision-Recall curve
- **Fig7.png** - Equal Error Rate (EER) curve
- **Fig8.png** - Detection Error Tradeoff (DET) curve
- **Fig9.png** - Attention weight distributions
- **Fig10.png** - Feature importance scores
- **Fig11.png** - Uncertainty quantification visualization
- **Fig12.png** - Noise robustness evaluation
- **Fig13.png** - Grad-CAM++ explanations

## How to Generate These Results

Run the notebook in `notebooks/model.ipynb`:

```bash
jupyter notebook notebooks/model.ipynb
```

The notebook will:
1. Load the dataset (WaveFake, LibriSpeech, VCTK)
2. Preprocess audio (feature extraction)
3. Train the MFFD-EUQM model
4. Evaluate on test set
5. Generate all results files and visualizations
6. Save outputs to this folder

## Results Summary

### Model Performance
- **Overall Accuracy:** 99.54%
- **AUC-ROC:** 0.9999
- **Equal Error Rate (EER):** 0.15%
- **Recall (Fake Detection):** 100.0%
- **False Positive Rate:** 0.58%

### Dataset Used
- **Total Samples:** 2,874
- **Real Audio:** 2,274 (79.1%)
- **Synthetic Audio:** 600 (20.9%)
- **Train/Val/Test Split:** 70% / 15% / 15%
- **Test Set Size:** 432 samples

### Vocoder Types Evaluated
- WaveGlow
- HiFi-GAN
- WaveNet
- Glow-TTS

### Noise Robustness
- Clean Audio (≥20 dB SNR): 100.0% accuracy
- Moderate Noise (10 dB SNR): 96.25% accuracy
- Heavy Noise (5 dB SNR): 84.38% accuracy
- Extreme Noise (0 dB SNR): 82.50% accuracy

## File Naming Convention

Results are organized by evaluation type:

```
results/
├── [core metrics]
│   ├── classification_report.txt
│   ├── detection_results.json
│   ├── training_history.csv
│
├── [ROC/performance curves]
│   ├── roc_data.csv
│   ├── eer_data.csv
│
├── [robustness evaluation]
│   ├── robustness_results.csv
│
└── [visualizations]
    ├── Fig1.png through Fig13.png
```

## Using Results in Publications

When citing results from this folder:

```bibtex
@article{mffd-euqm2024,
  title={Multi-Domain Feature Fusion with Explainability for Audio 
         Deepfake Detection: A Deep Learning Approach with Uncertainty 
         Quantification},
  authors={Ranganathan, Mohanasundaram and Rayban, Pranav and 
           Sharma, Ajitesh and Hansaj},
  journal={International Journal of Machine Learning and Cybernetics},
  year={2024},
  note={Results available in repository results/ folder}
}
```

## Reproducing Results

To reproduce the exact results:
1. Use random seed: 42
2. Use specified dataset split
3. Use identical model architecture
4. Follow preprocessing pipeline as documented
5. See README.md for complete reproducibility details

## Important Notes

⚠️ **Single-Seed Results:** All results shown are from a single training run with seed 42. Multi-run variance analysis is future work.

⚠️ **In-Distribution Performance:** Strong performance on this 432-sample test set should not be assumed to generalize to significantly larger or more diverse datasets.

⚠️ **Patent Protected:** Results are from patented technology. See PATENT_NOTICE.md for usage terms.

## Questions?

Refer to:
- README.md - Project overview
- PATENT_NOTICE.md - Patent and usage terms
- notebooks/model.ipynb - Implementation details
- Paper manuscript - Technical methodology
