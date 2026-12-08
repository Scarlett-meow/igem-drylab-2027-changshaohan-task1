# Run from the repository root: pymol -cq prep/prepare_structure.pml
reinitialize
load prep/4EY7.pdb, crystal
select ligand, crystal and chain A and resn E20
select receptor, crystal and chain A and polymer.protein
save docking/E20_crystal_chainA.pdb, ligand
save docking/receptor_chainA.pdb, receptor
quit
