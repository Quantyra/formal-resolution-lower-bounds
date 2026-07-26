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
- `PvNP.CNFResolution.S2238BSWTseitinWidthKernel.s2238_tseitinKn_dag_width_kernel_local`:
  local concrete `K_n` Tseitin DAG-resolution width kernel
  `(n/4)^2 ≤ refutationWidthDag r` for every refutation when `n ≥ 4`.
- `PvNP.CNFResolution.S2238BSWTseitinWidthKernel.s2238_tseitinKn_dag_size_width_kernel_local`
  and `..._nonvacuous`: package the local width kernel with the unconditional
  size-from-width inequality, including a non-vacuous existential witness.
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
lake build PvNP.S2238BSWTseitinWidthKernel
```

Run the audit surface:

```bash
lake build PvNP.Audit
# or:
lake env lean lean/PvNP/Audit.lean
```

## Priority statement (documented-search based)

In a documented search of proof-assistant libraries and repositories
(2026-07-18, re-run 2026-07-19; memos on file in the program's planning
records), we found no prior machine-checked resolution size lower bound for
any formula family in any proof assistant published before this artifact's
first public release (2026-06-19). We therefore believe, **as an
absence-of-evidence statement based on that documented search — not as an
established fact** — that these are the earliest kernel-verified resolution
size lower bounds for Tseitin formulas by public release date.

Mandatory context for this statement:

- **Coverage limits**: the search's recorded gaps include an unavailable
  Isabelle AFP full-text search, a partially-enumerated Rocq package index,
  and English-language index bias; every negative finding is bounded by
  them.
- **Axiomatized statements exist and are disclosed**: two Lean repositories
  contain resolution-lower-bound-*shaped* statements derived from declared
  `axiom`s importing the classical theorems without modeling a resolution
  proof system (`adrianioancozma/cubegraph`, whose own audit classifies 87
  axioms and which axiomatizes Ben-Sasson-Wigderson itself, and
  `gobbleyourdong/open_problems`'s `ResolutionBridge.lean`, "One axiom: the
  Ben-Sasson-Wigderson theorem (cited, not re-proved)"). This artifact's
  differentiator is that the resolution proof system is actually modeled and
  the bounds are proved from standard axioms only, with pinned profiles.
- **Name collisions**: "switching lemma" also names an unrelated
  cryptographic PRP/PRF lemma with existing formalizations, and "Tseitin"
  also names an unrelated semigroup recently formalized in Lean
  (`b-mehta/Alien`); neither is prior art for this artifact.
- This statement was adopted through the program's claim-boundary protocol
  with the owner's explicit direction (2026-07-19); the searches must be
  re-run before this wording is repeated in new venues.

## Releases

Version `v0.3.0` (2026-07-26) exports the local concrete `K_n` Tseitin
DAG-resolution width/size kernel pins from private source commit `074b5cf`
(`S2238BSWTseitinWidthKernel`). This is a local family pin over the
already-proved DAG width and narrowing stack; it is not a general BSW source
discharge and not a new exponential inversion theorem.

Version `v0.2.0` (2026-07-19) removes the inherited exploratory
`native_decide` probe material from `PvNP.TseitinCNFData` (~2,550 lines,
verified unreferenced by every publication-facing declaration): the
repository now contains no `sorry`, no `admit`, and no `native_decide`
anywhere, with the single named import axiom firewalled as documented in
`INTEGRITY-CLAIMS.md`.

## DOI

Concept DOI (all versions):

- DOI: `10.5281/zenodo.20757626`
- Badge target: `https://doi.org/10.5281/zenodo.20757626`

Version `v0.1.0` release:

- Release: `https://github.com/Quantyra/formal-resolution-lower-bounds/releases/tag/v0.1.0`

Version `v0.3.0` release:

- Release: `https://github.com/Quantyra/formal-resolution-lower-bounds/releases/tag/v0.3.0`
- Zenodo version DOI is recorded after auto-archive completes under concept
  DOI `10.5281/zenodo.20757626`.
