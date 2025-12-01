# GROMACS Molecular Dynamics Simulation

## 📁 Repository Structure
```
boshra-moradi/
├── input_files/
│   ├── topol.top        # System topology
│   ├── prod3-mol.gro    # Initial coordinates (GRO format)
│   ├── index.ndx        # Atom group indices
│   └── toppar/          # Force field parameters
│       ├── forcefield.itp
│       ├── TIP3.itp     # Water model
│       ├── SOD.itp      # Sodium ions
│       ├── CLA.itp      # Chloride ions
│       ├── PAA1.itp     # Molecule parameters
│       ├── HAA1.itp     # Molecule parameters
│       └── TUBE.itp     # Tube/membrane parameters
├── mdp_files/
│   └── prod.mdp         # Production MD simulation parameters
├── scripts/             # Automation scripts
├── README.md            # This file
└── .gitignore          # Git ignore rules
```

## 🔧 Files Description

### Essential Input Files
1. **prod.mdp** - Production molecular dynamics parameters
2. **topol.top** - System topology including molecule definitions
3. **prod3-mol.gro** - Initial atomic coordinates
4. **index.ndx** - Atom group definitions for analysis

### Force Field Parameters (toppar/)
- **forcefield.itp** - Main force field parameters
- **TIP3.itp** - TIP3P water model
- **SOD.itp**, **CLA.itp** - Ion parameters
- **PAA1.itp**, **HAA1.itp**, **TUBE.itp** - Custom molecule parameters

## 🚀 Quick Start

```bash
# 1. Generate simulation binary (tpr file)
gmx grompp -f mdp_files/prod.mdp \
           -c input_files/prod3-mol.gro \
           -p input_files/topol.top \
           -o production.tpr

# 2. Run production MD simulation
gmx mdrun -v -deffnm production \
          -nt 4  # Use 4 CPU threads

# 3. Analyze results
gmx energy -f production.edr -o temperature.xvg
```

## 📊 Example Analysis Commands

```bash
# Extract trajectory
gmx trjconv -f production.trr -s production.tpr -o production.xtc

# Calculate RMSD
gmx rms -s production.tpr -f production.xtc -o rmsd.xvg

# Calculate radius of gyration
gmx gyrate -s production.tpr -f production.xtc -o gyrate.xvg
```

## ⚙️ System Information
- **Software**: GROMACS
- **Force Field**: CHARMM/AMBER (custom)
- **Water Model**: TIP3P
- **Ions**: Na⁺, Cl⁻

## 📝 Notes
- This repository contains complete input files for running molecular dynamics simulations
- All force field parameters are included in the `toppar/` directory
- Simulation parameters can be adjusted in `prod.mdp`

## 👩‍🔧 Author
boshra-moradi
