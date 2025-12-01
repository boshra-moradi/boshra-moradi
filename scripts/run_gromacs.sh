#!/bin/bash
# GROMACS Simulation Automation Script
# Usage: bash scripts/run_gromacs.sh

echo "========================================="
echo "       GROMACS SIMULATION RUNNER        "
echo "========================================="

# Create output directory
mkdir -p ../output

# Step 1: Generate tpr file
echo "[1/3] Generating simulation binary (tpr)..."
gmx grompp -f mdp_files/prod.mdp \
           -c input_files/prod3-mol.gro \
           -p input_files/topol.top \
           -o ../output/production.tpr \
           -maxwarn 10

if [ $? -ne 0 ]; then
    echo "❌ Error: grompp failed!"
    exit 1
fi

echo "✅ tpr file created: ../output/production.tpr"

# Step 2: Run MD simulation
echo ""
echo "[2/3] Running production MD simulation..."
echo "This may take a while..."
echo ""

cd ../output
gmx mdrun -v -deffnm production \
          -nt 4  # Adjust based on available CPUs

if [ $? -ne 0 ]; then
    echo "❌ Error: mdrun failed!"
    exit 1
fi

# Step 3: Quick analysis
echo ""
echo "[3/3] Running quick analysis..."
echo "10 0" | gmx energy -f production.edr -o temperature.xvg > /dev/null 2>&1
echo "11 0" | gmx energy -f production.edr -o pressure.xvg > /dev/null 2>&1
echo "12 0" | gmx energy -f production.edr -o density.xvg > /dev/null 2>&1

echo ""
echo "========================================="
echo "          SIMULATION COMPLETE!          "
echo "========================================="
echo ""
echo "📊 Output files in 'output/' directory:"
echo "   - production.tpr  : Simulation binary"
echo "   - production.trr  : Trajectory"
echo "   - production.edr  : Energy data"
echo "   - production.log  : Log file"
echo "   - production.gro  : Final coordinates"
echo "   - *.xvg           : Analysis plots"
echo ""
echo "🎉 To analyze further, use:"
echo "   gmx energy -f production.edr"
echo ""
