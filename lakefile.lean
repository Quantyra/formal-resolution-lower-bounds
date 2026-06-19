import Lake
open Lake DSL

package formal_resolution_lower_bounds where
  -- Publication artifact for Lean-checked resolution lower-bound infrastructure.

require mathlib from git
  "https://github.com/leanprover-community/mathlib4" @ "v4.13.0"

@[default_target]
lean_lib PvNP where
  srcDir := "lean"
