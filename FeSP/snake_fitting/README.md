# Snake fitting (smoothing and time derivatives of effluent concentrations)

MATLAB code and data used to obtain the smoothed effluent concentrations of S(-II), P and Fe(II) and their first time derivatives (dC/dt). These are needed to calculate the net reaction rates with Eq. 1 of the paper (Section 2.6; algorithm in Supplementary Material, Section S1; settings in Table S3).

Code: L. Polerecky (Utrecht University), May 2025.

## Contents

| Path | Content |
|---|---|
| `snake_fitting.m` | The MATLAB function. Requires the Statistics and Machine Learning Toolbox (for `fcdf`). |
| `input/` | Measured effluent concentrations, one file per reactor: `pH<solution pH><pH of P adsorption>R<reactor>_updated.csv`, e.g. `pH7383R4` = sulfidation at pH 7.3, Lep with P adsorbed at pH 8.3, reactor 4. Columns: `time` (min), `P`, `S`, `Fe2` (mM). Empty cells = not measured at that time point. |
| `output_used_in_paper/S`, `/P`, `/Fe2` | The output files used in the paper, named `<input>_<signal>_<h1>_<h2>.csv`. |

Reactors: R1 = control without Lep, R2 and R3 = Lep without adsorbed P, R4 and R5 = Lep with adsorbed P (P is therefore zero in R1 to R3).

## How to run

1. Open `snake_fitting.m` in MATLAB and make this folder the current folder.
2. Select a dataset by setting its `if 0` block to `if 1` (and the currently active block to `if 0`).
3. In that block, keep only one `signal = ...` line active (comment out the other two). Each line holds the settings used for the paper: `snake_half_length = [h1 h2]` and `max_n = [n1 n2]` for the first and second smoothing pass.
4. Run `snake_fitting`. The output (`.csv` and a `.png` of the fit) is written to `input/`.
5. Optional: `display_graphs = 0` speeds up the run; `pause_after_each_fit >= 2` steps through the fits.

Output columns: `t` (0.5 min grid), `<signal>1` = smoothed concentration, `<signal>2` = cumulative sum of the derivative (consistency check; should approximately equal `<signal>1`), `d<signal>2.dt` = first time derivative (mM/min). The net rates in the paper were calculated from `<signal>1` and `d<signal>2.dt`.

## Settings used for the paper (Table S3)

h = half-length of the fitting window (data points on each side of the centre point), n = maximum polynomial order; first value = first pass, second value = second pass. The F-test threshold is p = 0.05 throughout.

| Solution pH / pH of P adsorption | Reactor | S(-II): h | S(-II): n | P: h | P: n | Fe(II): h | Fe(II): n |
|---|---|---|---|---|---|---|---|
| pH 7.3 / 7.3 | R1 | 9, 6 | 5, 3 | 6, 5 | 4, 3 | 5, 3 | 5, 4 |
| pH 7.3 / 7.3 | R2 | 9, 6 | 5, 3 | 6, 5 | 4, 3 | 5, 3 | 5, 4 |
| pH 7.3 / 7.3 | R3 | 7, 6 | 4, 4 | 6, 5 | 4, 3 | 4, 3 | 5, 3 |
| pH 7.3 / 7.3 | R4 | 11, 6 | 5, 3 | 6, 5 | 4, 3 | 5, 4 | 5, 4 |
| pH 7.3 / 7.3 | R5 | 9, 6 | 5, 4 | 6, 5 | 4, 3 | 4, 3 | 4, 3 |
| pH 7.3 / 8.3 | R1 | 10, 6 | 5, 3 | 7, 4 | 4, 3 | 7, 4 | 4, 3 |
| pH 7.3 / 8.3 | R2 | 12, 6 | 4, 3 | 7, 4 | 4, 3 | 7, 4 | 4, 3 |
| pH 7.3 / 8.3 | R3 | 8, 5 | 4, 2 | 8, 5 | 4, 3 | 7, 3 | 4, 3 |
| pH 7.3 / 8.3 | R4 | 9, 6 | 5, 3 | 10, 4 | 5, 3 | 4, 3 | 3, 4 |
| pH 7.3 / 8.3 | R5 | 6, 4 | 5, 3 | 10, 4 | 5, 3 | 4, 3 | 3, 2 |
| pH 8.3 / 7.3 | R1 | 7, 3 | 5, 4 | 10, 4 | 5, 3 | 4, 3 | 3, 2 |
| pH 8.3 / 7.3 | R2 | 7, 7 | 3, 3 | 10, 4 | 5, 3 | 9, 5 | 4, 2 |
| pH 8.3 / 7.3 | R3 | 7, 7 | 3, 3 | 10, 4 | 5, 3 | 9, 5 | 4, 2 |
| pH 8.3 / 7.3 | R4 | 7, 8 | 5, 3 | 12, 5 | 5, 4 | 9, 5 | 4, 2 |
| pH 8.3 / 7.3 | R5 | 11, 9 | 4, 4 | 13, 9 | 2, 2 | 9, 5 | 4, 2 |
| pH 8.3 / 8.3 | R1 | 11, 9 | 4, 4 | 13, 9 | 2, 2 | 9, 5 | 4, 2 |
| pH 8.3 / 8.3 | R2 | 11, 8 | 2, 3 | 13, 9 | 2, 2 | 9, 4 | 4, 3 |
| pH 8.3 / 8.3 | R3 | 11, 8 | 2, 3 | 13, 9 | 2, 2 | 9, 4 | 4, 3 |
| pH 8.3 / 8.3 | R4 | 5, 8 | 3, 3 | 8, 8 | 5, 4 | 9, 5 | 4, 2 |
| pH 8.3 / 8.3 | R5 | 14, 5 | 3, 3 | 12, 10 | 4, 4 | 9, 5 | 4, 3 |

## Reproducibility check

All 60 output files in `output_used_in_paper/` (20 reactors x S, P, Fe(II)) were recomputed from `input/` with this script and the settings above (MATLAB R2025a, December 2026) and agree with the stored files (maximum difference < 0.01% of the signal range; most files are identical).

Note: compared with the working version of the script, two lines were changed: `fldname` now points to `input/`, and the P settings for pH 7.3/8.3 R3 were set to `[8 5]`, the setting that was actually used for the stored output and listed in Table S3 (the script previously listed `[7 3]`). P is zero in this reactor (no adsorbed P), so the setting does not affect any result.
