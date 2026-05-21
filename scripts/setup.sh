#!/bin/bash
# MFFD-EUQM Setup Script
# This script sets up the project environment and installs dependencies
# Usage: bash setup.sh

set -e  # Exit on error

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║  MFFD-EUQM: Environment Setup Script                          ║"
echo "║  Multi-Domain Feature Fusion with Explainability              ║"
echo "║  Patent Protected by Government of India                      ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Detect Python version
echo "🔍 Checking Python installation..."
if command -v python3 &> /dev/null; then
    PYTHON_CMD=python3
    PYTHON_VERSION=$($PYTHON_CMD --version 2>&1 | awk '{print $2}')
    echo "  ✅ Python $PYTHON_VERSION found"
elif command -v python &> /dev/null; then
    PYTHON_CMD=python
    PYTHON_VERSION=$($PYTHON_CMD --version 2>&1 | awk '{print $2}')
    echo "  ✅ Python $PYTHON_VERSION found"
else
    echo "  ❌ Python not found. Please install Python 3.8 or higher."
    exit 1
fi

echo ""
echo "📦 Setting up virtual environment..."

# Create virtual environment
if [ ! -d "venv" ]; then
    echo "  Creating new virtual environment..."
    $PYTHON_CMD -m venv venv
    echo "  ✅ Virtual environment created"
else
    echo "  ⚠️  Virtual environment already exists"
fi

# Activate virtual environment
echo "  Activating virtual environment..."
source venv/bin/activate
echo "  ✅ Virtual environment activated"

echo ""
echo "⬆️  Upgrading pip, setuptools, and wheel..."
pip install --upgrade pip setuptools wheel
echo "  ✅ Package managers upgraded"

echo ""
echo "📥 Installing dependencies from requirements.txt..."

# Check if requirements.txt exists
if [ ! -f "requirements.txt" ]; then
    echo "  ❌ ERROR: requirements.txt not found"
    exit 1
fi

echo "  Installing packages (this may take several minutes)..."
pip install -r requirements.txt
echo "  ✅ All dependencies installed"

echo ""
echo "🔧 Verifying installation..."

# Check key packages
echo "  Checking PyTorch..."
$PYTHON_CMD -c "import torch; print(f'    PyTorch version: {torch.__version__}')" 2>/dev/null || echo "    ⚠️  PyTorch not fully configured"

echo "  Checking TensorFlow..."
$PYTHON_CMD -c "import tensorflow as tf; print(f'    TensorFlow version: {tf.__version__}')" 2>/dev/null || echo "    ⚠️  TensorFlow not installed"

echo "  Checking librosa..."
$PYTHON_CMD -c "import librosa; print(f'    librosa version: {librosa.__version__}')" 2>/dev/null || echo "    ⚠️  librosa not installed"

echo ""
echo "📁 Verifying project structure..."

REQUIRED_DIRS=("notebooks" "results" "models" "scripts")
for dir in "${REQUIRED_DIRS[@]}"; do
    if [ -d "$dir" ]; then
        echo "  ✅ $dir/ exists"
    else
        echo "  ⚠️  Creating missing directory: $dir/"
        mkdir -p "$dir"
    fi
done

echo ""
echo "📄 Verifying documentation files..."

REQUIRED_FILES=("README.md" "PATENT_NOTICE.md" "LICENSE" "requirements.txt" ".gitignore")
for file in "${REQUIRED_FILES[@]}"; do
    if [ -f "$file" ]; then
        echo "  ✅ $file exists"
    else
        echo "  ⚠️  WARNING: $file not found"
    fi
done

echo ""
echo "🧪 Running basic diagnostics..."

# Test PyTorch
echo "  Testing PyTorch..."
$PYTHON_CMD -c "
import torch
import numpy as np
x = torch.randn(1, 3, 256)
print(f'    Tensor creation: OK')
print(f'    Device: CPU' if not torch.cuda.is_available() else f'    Device: GPU ({torch.cuda.get_device_name(0)})')
" 2>/dev/null || echo "    ⚠️  PyTorch test failed"

# Test NumPy
echo "  Testing NumPy..."
$PYTHON_CMD -c "
import numpy as np
x = np.random.randn(100, 100)
y = np.dot(x, x.T)
print(f'    Array operations: OK')
" 2>/dev/null || echo "    ⚠️  NumPy test failed"

# Test Pandas
echo "  Testing Pandas..."
$PYTHON_CMD -c "
import pandas as pd
df = pd.DataFrame({'A': [1, 2, 3], 'B': [4, 5, 6]})
print(f'    DataFrame operations: OK')
" 2>/dev/null || echo "    ⚠️  Pandas test failed"

echo ""
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║  ✅ Setup Complete!                                            ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""
echo "🚀 Next Steps:"
echo ""
echo "1. Activate virtual environment (if not already active):"
echo "   source venv/bin/activate"
echo ""
echo "2. Start Jupyter and open notebook:"
echo "   jupyter notebook notebooks/model.ipynb"
echo ""
echo "3. Or use Jupyter Lab:"
echo "   jupyter lab notebooks/model.ipynb"
echo ""
echo "4. Run the demo notebook:"
echo "   jupyter notebook notebooks/demo.ipynb"
echo ""
echo "5. To deactivate virtual environment when done:"
echo "   deactivate"
echo ""
echo "📚 Documentation:"
echo "  - Read README.md for project overview"
echo "  - Check PATENT_NOTICE.md for patent information"
echo "  - See GITHUB_UPLOAD_GUIDE.md for GitHub instructions"
echo ""
echo "⚠️  IMPORTANT REMINDERS:"
echo "  - This project is PATENT PROTECTED by Government of India"
echo "  - Non-commercial research use only without permission"
echo "  - Proper attribution required in all publications"
echo "  - See PATENT_NOTICE.md for complete terms"
echo ""
echo "✨ You're ready to start using MFFD-EUQM!"
echo ""
