import PvNP.DagExpExplicit
import PvNP.ResolutionImportedExpanderBound

/-!
# Formal Resolution Lower Bounds Audit Surface

This module pins the axiom profile of the publication-facing theorem surface.
-/

/-- info: 'PvNP.CNFResolution.DagNarrowsSqrt.dagSize_ge_exp_quarter_uncond' depends on axioms: [propext,
 Classical.choice,
 Quot.sound] -/
#guard_msgs in
#print axioms PvNP.CNFResolution.DagNarrowsSqrt.dagSize_ge_exp_quarter_uncond

/-- info: 'PvNP.CNFResolution.DagNonVacuity.dagSize_ge_exp_quarter_nonvacuous' depends on axioms: [propext,
 Classical.choice,
 Quot.sound] -/
#guard_msgs in
#print axioms PvNP.CNFResolution.DagNonVacuity.dagSize_ge_exp_quarter_nonvacuous

/-- info: 'PvNP.CNFResolution.DagExpExplicit.dagSize_log_ge_quadratic' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms PvNP.CNFResolution.DagExpExplicit.dagSize_log_ge_quadratic

/-- info: 'PvNP.CNFResolution.resolution_expander_tseitin_trace_line_lower_bound_imported' depends on axioms: [PvNP.CNFResolution.resolution_expander_tseitin_trace_line_lower_bound_imported] -/
#guard_msgs in
#print axioms PvNP.CNFResolution.resolution_expander_tseitin_trace_line_lower_bound_imported

/-- info: 'PvNP.CNFResolution.resolution_expander_tseitin_explicit_exponential_size_lower_bound_modulo_import' depends on axioms: [propext,
 PvNP.CNFResolution.resolution_expander_tseitin_trace_line_lower_bound_imported] -/
#guard_msgs in
#print axioms PvNP.CNFResolution.resolution_expander_tseitin_explicit_exponential_size_lower_bound_modulo_import
