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
| `PvNP.CNFResolution.S2238BSWTseitinWidthKernel.s2238_tseitinKn_dag_width_kernel_local` | `propext`, `Classical.choice`, `Quot.sound` | proven-standard local kernel pin |
| `PvNP.CNFResolution.S2238BSWTseitinWidthKernel.s2238_tseitinKn_dag_size_width_kernel_local` | `propext`, `Classical.choice`, `Quot.sound` | proven-standard local kernel pin |
| `PvNP.CNFResolution.S2238BSWTseitinWidthKernel.s2238_tseitinKn_dag_size_width_kernel_nonvacuous` | `propext`, `Classical.choice`, `Quot.sound` | proven-standard local kernel witness |
| `PvNP.CNFResolution.resolution_expander_tseitin_trace_line_lower_bound_imported` | itself | named-import axiom |
| `PvNP.CNFResolution.resolution_expander_tseitin_explicit_exponential_size_lower_bound_modulo_import` | `propext`, named Urquhart/BW import | carries-named-import |

No locally proven declaration above depends on `sorryAx`. The imported-boundary
theorem is true only modulo the named Urquhart/Ben-Sasson-Wigderson import.

As of `v0.3.0-rc` the repository still contains **no** `native_decide`
anywhere: the inherited exploratory probe material in `PvNP.TseitinCNFData`
(unreferenced by every publication-facing declaration; verified by dependency
scan) was removed in `v0.2.0`. The publication-facing declarations above are
pinned by `lean/PvNP/Audit.lean`; their trusted axiom profiles are exactly the
rows in the table, and no declaration in the repository uses `sorry`, `admit`,
or `native_decide`. The single declared axiom is the named
Urquhart/Ben-Sasson-Wigderson import listed above, firewalled to its one
conditional consumer.

The S2238 local kernel pins are concrete `K_n` Tseitin DAG-resolution
width/size packaging over already-proved DAG stack theorems. They do not
discharge a general BSW Section 5 source for other families, do not invert the
size-from-width inequality into a standalone exponential form beyond the
existing capstone surface, and do not expand the non-claims boundary.

## Re-Verification

```bash
lake env lean lean/PvNP/Audit.lean
```
