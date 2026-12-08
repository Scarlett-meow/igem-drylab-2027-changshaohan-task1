# Run from the repository root: pymol -cq pymol/make_figures.pml
reinitialize
load docking/receptor_chainA.pdb, receptor
load docking/E20_crystal_chainA.pdb, ligand
hide everything
show cartoon, receptor
color gray70, receptor
show sticks, ligand
color tv_orange, ligand
set stick_radius, 0.22
bg_color white
set ray_opaque_background, on
set antialias, 2
set ray_shadows, off
set orthoscopic, on
orient receptor
zoom receptor, 4
png figures/01_overview.png, 2400, 1800, ray=1

load docking/E20_vina_seed2030_top.pdb, predicted
hide everything
show cartoon, receptor
color gray70, receptor
select pocket, byres (receptor within 4 of ligand)
show sticks, pocket
color gray50, pocket
show sticks, ligand
show sticks, predicted
hide everything, hydro
color tv_blue, ligand
color tv_orange, predicted
set stick_radius, 0.18
set cartoon_transparency, 0.45, receptor
zoom ligand, 4
png figures/02_overlay_seed2030.png, 2400, 1800, ray=1

hide sticks, pocket
select keyres, receptor and resi 72+86+295
show sticks, keyres
color gray35, keyres
set cartoon_transparency, 0.65, receptor
set label_size, 20
set label_color, black
label (receptor and resi 72 and name CA), "Tyr72"
label (receptor and resi 86 and name CA), "Trp86"
label (receptor and resi 295 and name CA), "Phe295"
set label_position, (-5.0, -1.0, 0.0), (receptor and resi 295 and name CA)
deselect
zoom ligand, 5
distance hb_candidate, (ligand and name O24), (receptor and chain A and resi 295 and name N)
set dash_color, cyan, hb_candidate
set dash_width, 2.5, hb_candidate
png figures/03_pocket_seed2030.png, 2400, 1800, ray=1
quit
