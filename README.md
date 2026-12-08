# 4EY7–E20 Redocking

JLU-CP iGEM 2027 Dry Lab Technical Assessment — Task 1

This project uses AutoDock Vina to redock donepezil (ligand E20) into human acetylcholinesterase (PDB ID: 4EY7) and compare the predicted pose with the crystallographic pose. Chain A was used as the receptor.

## Repository structure

```text
.
├── README.md
├── AI_USAGE.md
├── environment.yml
├── docking/
│   ├── receptor_chainA.pdb
│   ├── receptor_chainA.pdbqt
│   ├── E20_crystal_chainA.pdb
│   ├── E20_crystal_chainA.pdbqt
│   ├── config.txt
│   ├── E20_vina_seed2030.pdbqt
│   ├── E20_vina_seed2030_top.pdb
│   ├── vina_seed2030.txt
│   └── rmsd_seed2030.py
├── figures/
│   ├── 01_overview.png
│   ├── 02_overlay_seed2030.png
│   ├── 03_pocket_seed2030.png
│   └── captions.md
├── pymol/
│   └── make_figures.pml
└── prep/
    ├── 4EY7.pdb
    └── prepare_structure.pml
```

The original structure is stored in `prep/`. The prepared inputs, Vina configuration, all predicted poses, log, extracted top pose and RMSD script are stored in `docking/`. The three submitted figures and their captions are in `figures/`. All data files and PNGs are preserved from the original submission materials.

## Software and environment

Original environment (as recorded during the project):

- Windows 11; Miniforge environment `igem4ey7`
- Python 3.11
- AutoDock Vina 1.2.7
- Open Babel 3.2.1
- PyMOL Open-Source 3.1.0

The included `environment.yml` is a reconstructed environment template, not an export of the original environment. It leaves Open Babel and PyMOL versions unpinned for platform compatibility. For exact reproduction, use the original software versions where available. Install the AutoDock Vina 1.2.7 executable separately and make it available as `vina` on PATH (or replace `vina` below with the executable path). The environment template was not installation-tested during packaging.

Open a Miniforge Prompt in the repository root. If the environment does not already exist:

```bash
conda env create -f environment.yml
conda activate igem4ey7
```

If it already exists, use `conda activate igem4ey7`. Run the following commands from the repository root unless specified otherwise. The supplied data are ready to inspect; to reproduce the full workflow, work on a separate copy because the commands regenerate the output files.

## Reproduction workflow

### 1. Select the receptor and crystallographic ligand

The original structure was downloaded from [RCSB PDB: 4EY7](https://www.rcsb.org/structure/4EY7). The included `prep/4EY7.pdb` is the original input.

```bash
pymol -cq prep/prepare_structure.pml
```

The script reproduces the documented PyMOL selections: `chain A and resn E20` for the ligand, and `chain A and polymer.protein` for the receptor. The receptor selection excludes the ligand, water and the non-protein crystallization additives NAG, EDO and NO3. The crystallographic E20 ligand is saved separately as the reference pose. Both files are written to `docking/`.

### 2. Convert the receptor and ligand to PDBQT

From the repository root, enter the docking directory:

```bash
cd docking
obabel receptor_chainA.pdb -O receptor_chainA.pdbqt -h -xr --partialcharge gasteiger
obabel E20_crystal_chainA.pdb -O E20_crystal_chainA.pdbqt -p 7.4 --partialcharge gasteiger
```

The receptor conversion adds hydrogens, assigns Gasteiger partial charges, and writes the receptor as rigid. The ligand conversion adds hydrogens using the specified pH model and assigns partial charges.

### 3. Calculate the ligand center and configure the search box

The geometric center of the 28 crystallographic E20 heavy atoms is:

| Axis | Center (Å) | Box length (Å) |
|---|---:|---:|
| X | -14.108 | 26 |
| Y | -43.833 | 26 |
| Z | 27.670 | 26 |

The Vina configuration uses a cubic search box, an exhaustiveness of 32, up to 20 modes, an energy range of 4 kcal/mol, and random seed 2030. The settings are saved in `docking/config.txt`.

### 4. Run Vina and extract the top-ranked pose

While in `docking/`, run:

```bash
vina --config config.txt --out E20_vina_seed2030.pdbqt > vina_seed2030.txt 2>&1
obabel E20_vina_seed2030.pdbqt -O E20_vina_seed2030_top.pdb -f 1 -l 1
```

The supplied original run produced 19 poses. The Vina log records the affinity and distance from the best predicted mode for each mode.

### 5. Calculate RMSD

While in `docking/`, run:

```bash
python rmsd_seed2030.py
```

The script matches atoms by atom name, excludes hydrogen atoms, and calculates RMSD directly in the unchanged receptor coordinate frame. It does not superimpose the structures before calculating RMSD. It checks that both structures contain the same 28 named heavy atoms. The RMSD columns in Vina's score table compare predicted modes with one another; they are not the RMSD between the top-ranked pose and the crystallographic pose.

Expected output for the supplied files:

```text
Matched heavy atoms: 28
Heavy-atom RMSD: 0.378 Å
```

### 6. Render the figures

Return to the repository root from `docking/`:

```bash
cd ..
pymol -cq pymol/make_figures.pml
```

The script requests ray-traced 2400 × 1800 pixel PNGs with a white background. The supplied PNG files have an actual resolution of 2048 × 1536 pixels; their longer edge satisfies the assessment's 2000 pixel minimum. They are preserved as supplied.

## Results

| Metric | Result |
|---|---:|
| Top-ranked Vina score | −12.20 kcal/mol |
| Direct heavy-atom RMSD | 0.378 Å |
| Matched heavy atoms | 28 |
| Candidate O24–Phe295 N distance (crystal pose) | 2.94 Å |

The top-ranked pose meets the assessment's 2 Å success convention. The cyan dashed line in Figure 3 marks a geometrically plausible candidate hydrogen bond between ligand O24 and the backbone N atom of Phe295. The distance alone does not establish a hydrogen bond or demonstrate binding affinity. Redocking success in this system does not establish that the method will be accurate for other ligands or receptors.

The RMSD was re-calculated from the supplied coordinate files during final packaging; the score was checked against the original Vina output. The ligand center and the candidate contact distance were also checked directly from the supplied coordinates. Vina, Open Babel, and PyMOL were not rerun during packaging.

## Figures

### Figure 1 — Overall view

![Overall structure](figures/01_overview.png)

Overall view of human acetylcholinesterase chain A, with crystallographic E20 shown in orange in its binding pocket.

### Figure 2 — Pose overlay

![Crystal and predicted poses](figures/02_overlay_seed2030.png)

Overlay of crystallographic E20 (blue) and the Vina top-ranked pose (orange); the direct heavy-atom RMSD is 0.378 Å.

### Figure 3 — Binding pocket

![Binding pocket](figures/03_pocket_seed2030.png)

Close-up of the E20 binding pocket showing Tyr72, Trp86 and Phe295; the cyan dashed line marks the candidate hydrogen bond between E20 O24 and Phe295 backbone N.

## Assessment questions

### 1. What does redocking test?

Redocking starts from an experimental protein–ligand complex, removes the ligand, and docks that same ligand back into the prepared receptor. The predicted top-ranked pose is compared with the crystallographic pose using heavy-atom RMSD. This tests whether the preparation and docking setup can reproduce the known binding pose for the 4EY7–E20 system.

### 2. What RMSD did you obtain? Was it successful?

The direct heavy-atom RMSD was **0.378 Å** across **28 matched heavy atoms**. Since this is below 2 Å, the pose reproduction meets the assessment's success convention.

### 3. Which step took the longest to resolve, and how?

The most time-consuming step was refining the binding-pocket figure. I adjusted the PyMOL view and label positions, then added and checked the candidate hydrogen-bond annotation before rendering the final image.

## References

- RCSB PDB, structure [4EY7](https://www.rcsb.org/structure/4EY7).
- Eberhardt et al. (2021). AutoDock Vina 1.2.0. DOI: [10.1021/acs.jcim.1c00203](https://doi.org/10.1021/acs.jcim.1c00203).
- Trott and Olson (2010). AutoDock Vina. DOI: [10.1002/jcc.21334](https://doi.org/10.1002/jcc.21334).
