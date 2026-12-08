from pathlib import Path
from math import sqrt

DATA_DIR = Path(__file__).resolve().parent

def read_atoms(filename, pdbqt=False):
    atoms = {}
    for line in (DATA_DIR / filename).read_text().splitlines():
        if not line.startswith(("ATOM  ", "HETATM")):
            continue

        name = line[12:16].strip()

        if pdbqt:
            atom_type = line.split()[-1].upper()
            if atom_type.startswith("H"):
                continue
        else:
            element = line[76:78].strip().upper()
            if element in {"H", "D"}:
                continue

        xyz = tuple(float(line[i:i + 8]) for i in (30, 38, 46))
        atoms[name] = xyz

    return atoms

crystal = read_atoms("E20_crystal_chainA.pdb")
predicted = read_atoms("E20_vina_seed2030_top.pdb")

if set(crystal) != set(predicted) or len(crystal) != 28:
    raise ValueError("Expected the same 28 named heavy atoms in both structures.")

common = sorted(set(crystal) & set(predicted))
rmsd = sqrt(sum(
    sum((crystal[name][i] - predicted[name][i]) ** 2 for i in range(3))
    for name in common
) / len(common))

print("Matched heavy atoms:", len(common))
print(f"Heavy-atom RMSD: {rmsd:.3f} Å")