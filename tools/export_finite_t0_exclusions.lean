/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import TopologyByExample.Slices.FiniteT0.Audit

/-!
# Export finite T₀ exclusions

Run with `lake env lean --run ../tools/export_finite_t0_exclusions.lean` from `lean/`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

/-- Print the clauses attached to the checked Lean rules. -/
def main : IO Unit :=
  IO.println TopologyByExample.FinitePoset.auditExport.compress
