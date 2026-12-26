# Lumerical FDTD: Q of a ring resonator versus gap

Simulate a silicon-nitride ring next to a bus waveguide for a series of gaps and extract the intrinsic Q and the coupling law.

![Output of the example](example.png)

## Background

A narrower gap couples more light and lowers Q. Fitting 1/Q against the gap separates the loss of the ring from the coupling and gives the numbers needed by analytic ring models.

## Requirements

- Ansys Lumerical FDTD for new simulations (used in 2017; exact release not recorded). MATLAB for the analysis.
- Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

In Lumerical FDTD open and run `run_gap_sweep.lsf` (settings are at the top). In MATLAB, `run_example` analyses the ten FDTD results stored in `data`.

## Files

| File | Content |
|---|---|
| `example.png` | figure made by the example |
| `fit_gap.m` | Fit 1/Q = 1/Qi + (1/Q0)*exp(-gap/d) to loaded Q versus gap. |
| `read_q.m` | Quality factor at wavelength lam0 (nm) from a saved Q-analysis result. |
| `run_example.m` | example |
| `run_gap_sweep.lsf` | Lumerical FDTD: Q and Purcell factor of a SiN ring next to a bus waveguide, |
| `test_tool.m` | automatic checks |
| `data/` | stored results |
| `original/` | original scripts, kept unchanged for reference |

## Functions: inputs and outputs

```text
f = fit_gap(gap,Q)
  FIT_GAP  Fit 1/Q = 1/Qi + (1/Q0)*exp(-gap/d) to loaded Q versus gap.
     f.Qi intrinsic Q, f.Q0, f.d decay length (unit of gap), f.critical_gap where the
     coupling Q equals Qi, f.model function handle Q(gap)

[Q,dQ,lam] = read_q(file,probe,lam0)
  READ_Q  Quality factor at wavelength lam0 (nm) from a saved Q-analysis result.
     probe name of the time-monitor group: QA1..QA6, QB1..QB5, QC1, QC2
     The resonances found by the monitor are sorted and interpolated at lam0.
```

## Checks

The fit recovers known parameters; all ten stored results load. The Lumerical script was tidied from the 2017 originals but could not be run here (no Lumerical licence): test one gap first. The originals are in `original`.

## Limits

3D runs of a ring of 6 um radius need several GB of memory and hours. Q values are for 738 nm, TM.

## Origin

- Author: G. Alagappan
- Original codes: 2017-10-23 to 2017-10-24
- Cleaned, documented and tested as far as stated above in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2017-10-23 to 2017-10-24; rewritten or packaged in December 2026.

## Please cite

No paper was found that describes exactly this code. If you use it, please cite this repository and, where it fits, the related work:

- Y. Akimov, A. A. Eapen, S. Zhu, D. K. T. Ng, N. Li, W. L. Loh, L. T. Lee, G. Alagappan, and A. P. Anthur, "Eigenmode decomposition method for full-wave modeling of microring resonators", Phys. Rev. A 109, 043514 (2024). https://doi.org/10.1103/PhysRevA.109.043514
- D. A. Kalashnikov, G. Alagappan, T. Hu, N. Lim, V. Leong, C. E. Png, and L. A. Krivitsky, "Tuning of Silicon Nitride Micro-Cavities by Controlled Nanolayer Deposition", Scientific Reports 12, 15074 (2022). https://doi.org/10.1038/s41598-022-19255-9

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.

The scripts were written for Ansys Lumerical, which needs its own commercial licence.
