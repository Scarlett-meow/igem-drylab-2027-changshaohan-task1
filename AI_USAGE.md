# AI Usage Disclosure

## Tool and environment

- AI tool: Codex desktop app
- Model: GPT-6
- Operating system: Windows 11
- Conda environment: `igem4ey7`
- Software used: AutoDock Vina 1.2.7, Open Babel 3.2.1, PyMOL Open-Source 3.1.0, and Python 3.11

## AI-assisted work

Codex explained the redocking workflow and the purpose of each step, suggested commands and PyMOL selections, and helped interpret the Vina scores and RMSD results. It drafted the RMSD script, the PyMOL figure-rendering script, and initial versions of the README text and figure captions. I ran the commands and scripts locally, reviewed the results, and adjusted the figure labels.

## Work completed by the applicant

I selected the 4EY7–E20 system, prepared the working directory, installed and activated the software environment, selected and saved the receptor and ligand, converted the files to PDBQT, configured and ran Vina, extracted the top-ranked pose, and calculated the heavy-atom RMSD. I also ran the PyMOL rendering script and checked the resulting figures.

## Challenges and useful prompts

One challenge was distinguishing commands for the Miniforge Prompt from commands for the PyMOL command line. I resolved this by running each command in the appropriate window and checking its output before continuing.

The most useful guidance was to ask for plain-language explanations and one command at a time, with each result checked before moving to the next step. This helped me understand and verify the workflow as I carried it out.

## Final submission packaging

- AI tool: ChatGPT, GPT-6.2; Linux-based execution environment for file organization and verification.
- AI assistance: arranged the supplied files into the assessment's recommended directory structure, updated README paths and reproduction instructions, added a path anchor and a heavy-atom-set check to the RMSD script, adjusted input paths in the existing PyMOL rendering script, created a preparation script from the documented selections, added figure captions, and generated a reconstructed Conda environment template.
- Verification: recalculated RMSD from the supplied coordinates and checked the Vina output, ligand center, candidate contact distance, and PNG dimensions. The original PDB/PDBQT files, Vina configuration and log, and PNG figures were preserved without modification. No new docking or rendering run was performed during packaging. The environment template was not installation-tested.
