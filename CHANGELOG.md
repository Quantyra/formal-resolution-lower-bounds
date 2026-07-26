# Changelog

## v0.3.0 (release candidate)

- Exported `PvNP.S2238BSWTseitinWidthKernel` from private source commit `074b5cf`.
- Publication-facing pins:
  - `s2238_tseitinKn_dag_width_kernel_local`
  - `s2238_tseitinKn_dag_size_width_kernel_local`
  - `s2238_tseitinKn_dag_size_width_kernel_nonvacuous`
- Audit, README, INTEGRITY-CLAIMS, CITATION.cff, and `.zenodo.json` updated.
- Boundary unchanged: concrete `K_n` Tseitin DAG-resolution width/size only; no
  NP/circuit/Frege/PHP/P-vs-NP claim.

## v0.2.0

- Removed inherited exploratory `native_decide` probe material from
  `PvNP.TseitinCNFData`.
- Theorem surface otherwise unchanged from v0.1.0.

## v0.1.0

- Initial curated publication artifact for explicit Tseitin DAG-resolution
  lower bounds and the separate named-import expander-Tseitin boundary.
