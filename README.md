# Spatial Adiabatic Passage of Ultracold Atoms in Optical Tweezers

> Reproducing and formally verifying the SAP protocol from [arXiv:2305.16228](https://arxiv.org/abs/2305.16228) (Florshaim et al., Technion, 2023) using **Wolfram Mathematica** for numerical simulation and **Lean 4** for formal verification.

## What Is This?

This project demonstrates a two-tool pipeline for quantum physics research:

1. **Wolfram Mathematica** — Numerically simulates the Spatial Adiabatic Passage (SAP) protocol, reproducing key figures (2, 3, 4) from the paper and verifying the dark state property `H|D⟩ = 0` numerically.
2. **Lean 4** — Formally proves the core mathematical properties of the SAP Hamiltonian and dark state, providing machine-checked certainty that the results hold for all possible parameter values, not just the ones tested numerically.

The entire pipeline is orchestrated by **Amp** (an AI coding agent), which reads the paper, generates the WolframScript code, runs it, and then generates the Lean 4 proofs.

## Repository Structure

`
.
+-- mathematica/
|   +-- sap_simulation.wl       # WolframScript code (run with wolframscript)
+-- lean/
|   +-- DarkState.lean          # Minimal Lean 4 proof (4 theorems)
|   +-- SAP.lean                # Extended Lean 4 proofs with adiabatic condition
+-- outputs/
|   +-- fig3a_counter_intuitive.png   # Counter-intuitive SAP: 89.7% transfer
|   +-- fig3b_intuitive.png           # Intuitive sequence: 82.7% middle trap
|   +-- fig3c_weak_coupling.png       # Weaker coupling: incomplete transfer
|   +-- fig4_fidelity_map.png         # Fidelity parameter sweep
|   +-- fig2a_tunneling.png           # Tunneling oscillations
|   +-- fig2c_tunneling_rate.png      # Tunneling rate vs distance
|   +-- spectral_gap.png              # Adiabaticity analysis
|   +-- results.json                  # Structured numerical results
|   +-- amp_mathematica_log.txt       # Simulated Amp terminal output
|   +-- amp_lean_log.txt              # Simulated Amp terminal output
+-- presentation/
|   +-- sap_demo.html           # 13-slide interactive presentation (open in browser)
|   +-- user_guide.html         # Non-scientist user guide (open in browser)
|   +-- *.png                   # Images for the presentation
+-- LICENSE                     # MIT License
+-- .gitignore
+-- README.md                   # This file
`

## Key Results

| Metric | Counter-intuitive SAP | Intuitive sequence |
|--------|----------------------|-------------------|
| Final P1 (trap 1) | 7.0% | 7.0% |
| Final P2 (middle trap) | **3.3%** (low!) | **82.7%** (high!) |
| Final P3 (trap 3) | **89.7%** (high!) | **10.3%** (low!) |
| Dark state H|D> | **{0, 0, 0}** verified | N/A |

## Lean 4 Theorems Proven

| Theorem | Statement (plain English) |
|---------|--------------------------|
| `H_mul_D_eq_zero` | H times dark state = 0 for any tunneling rates |
| `D_middle_zero` | Dark state has zero population on the middle trap |
| `H_symmetric` | Hamiltonian is real symmetric (Hermitian) |
| `gapSq_nonneg` | Spectral gap squared is non-negative |

## How to Run

### Mathematica Simulation

Requires [WolframScript](https://www.wolfram.com/wolframscript/) (confirmed working with version 14.3):

`
wolframscript -file mathematica/sap_simulation.wl
`

This generates all 7 figures in `outputs/` and prints results to the console.

### Lean 4 Proofs

Requires [Lean 4](https://lean-lang.org/) and [Mathlib](https://github.com/leanprover/mathlib4):

`
cd lean
lake build
`

### Presentation

Open `presentation/sap_demo.html` in any modern web browser. Navigate with arrow keys, spacebar, or swipe. Click the green "hot run" buttons on slides 5, 9, and 10 to see simulated Amp terminal output.

### User Guide

Open `presentation/user_guide.html` in any browser for a complete non-scientist walkthrough of the demo.

## The Physics in Brief

Spatial Adiabatic Passage (SAP) is a technique for transferring atoms between three optical tweezers without populating the middle trap. It uses a counter-intuitive pulse sequence (bringing the destination trap closer before the source) to maintain the system in a "dark state" — a quantum superposition of only the outer traps with zero amplitude on the middle trap.

The Hamiltonian is:

`
H(t) = (hbar/2) * [[0, J12(t), 0], [J12(t), 0, J23(t)], [0, J23(t), 0]]
`

The dark state `|D> = cos(theta)|psi1> - sin(theta)|psi3>` with `tan(theta) = J12/J23` satisfies `H|D> = 0`.

## Citation

If you use this work, please cite the original paper:

`
Florshaim, Y., Zohar, E., Koplovich, D.Z., Meltzer, I., Weill, R.,
Nemirovsky, J., Stern, A., & Sagi, Y. (2023).
Spatial adiabatic passage of ultracold atoms in optical tweezers.
arXiv:2305.16228.
`

## License

MIT License - see [LICENSE](LICENSE) for details.
