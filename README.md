# Formal Resolution Lower Bounds in Lean 4

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.20757626.svg)](https://doi.org/10.5281/zenodo.20757626)

This repository is a curated Lean 4 publication artifact for the `PvNP`
resolution proof-complexity line. It is split from the private Quantyra/PvNP
research workspace so the theorem surface is narrow, reproducible, and easy to
cite by release/DOI.

## Theorem Surface

- `PvNP.CNFResolution.DagExpExplicit.dagSize_log_ge_quadratic`: explicit
  division-free `2^Omega(n^2)` DAG-resolution size-growth capstone for the
  concrete `K_n` Tseitin family, stated as a logarithmic lower bound for
  `n >= 32`.
- `PvNP.CNFResolution.DagNonVacuity.dagSize_ge_exp_quarter_nonvacuous`: a
  non-vacuous existential version showing a DAG refutation exists and satisfies
  the exponential-size lower-bound inequality.
- `PvNP.CNFResolution.DagNarrowsSqrt.dagSize_ge_exp_quarter_uncond`: the
  unconditional every-refutation exponential DAG-resolution size bound feeding
  the explicit capstone.
- `PvNP.CNFResolution.resolution_expander_tseitin_explicit_exponential_size_lower_bound_modulo_import`:
  separate conditional/import-boundary theorem for expander-Tseitin resolution,
  true only modulo the named Urquhart/Ben-Sasson-Wigderson import axiom.

## Non-Claims Boundary

This artifact does **not** prove or imply:

- `P != NP` or `P = NP`;
- an NP or circuit lower bound;
- a Frege/PHP lower bound;
- a general lower bound for all proof systems.

The unconditional results are resolution proof-system results for explicit
Tseitin families in the formalized model. The imported-boundary theorem is
clearly conditional on a named classical result and is not counted as a local
proof of that imported combinatorial core.

## Reproducibility

Toolchain: `leanprover/lean4:v4.13.0`.

Build the main artifact:

```bash
lake build PvNP.DagExpExplicit
```

Run the audit surface:

```bash
lake env lean lean/PvNP/Audit.lean
```

## DOI

Version `v0.1.0` is archived on Zenodo:

- DOI: `10.5281/zenodo.20757626`
- Release: `https://github.com/Quantyra/formal-resolution-lower-bounds/releases/tag/v0.1.0`
