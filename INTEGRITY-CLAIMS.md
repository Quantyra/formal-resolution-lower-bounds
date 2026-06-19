# Integrity & Claims Ledger

**Scope:** this document states what this repository proves locally and what is
conditional on a named imported theorem. The audit surface is
`lean/PvNP/Audit.lean`.

## Non-Claims

This repository does **not** establish or imply:

- `P != NP` or `P = NP`;
- an NP or circuit lower bound;
- a Frege/PHP lower bound;
- a general lower bound for all proof systems.

## Pinned Declarations

| Declaration | Axioms | Classification |
|---|---|---|
| `PvNP.CNFResolution.DagNarrowsSqrt.dagSize_ge_exp_quarter_uncond` | `propext`, `Classical.choice`, `Quot.sound` | proven-standard |
| `PvNP.CNFResolution.DagNonVacuity.dagSize_ge_exp_quarter_nonvacuous` | `propext`, `Classical.choice`, `Quot.sound` | proven-standard witness |
| `PvNP.CNFResolution.DagExpExplicit.dagSize_log_ge_quadratic` | `propext`, `Classical.choice`, `Quot.sound` | proven-standard capstone |
| `PvNP.CNFResolution.resolution_expander_tseitin_trace_line_lower_bound_imported` | itself | named-import axiom |
| `PvNP.CNFResolution.resolution_expander_tseitin_explicit_exponential_size_lower_bound_modulo_import` | `propext`, named Urquhart/BW import | carries-named-import |

No locally proven declaration above depends on `sorryAx`. The imported-boundary
theorem is true only modulo the named Urquhart/Ben-Sasson-Wigderson import.

`PvNP.TseitinCNFData` contains inherited `native_decide` checks for finite
concrete Tseitin/CNF certificate data. The publication-facing declarations above
are pinned by `lean/PvNP/Audit.lean`; their trusted axiom profiles are exactly
the rows in the table.

## Re-Verification

```bash
lake env lean lean/PvNP/Audit.lean
```
