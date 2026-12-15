/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.Theorems.CountablyCompactPerfectlyNormalWeight

/-!
# Compact perfectly normal spaces have weight at most the continuum (TBE-OP-8277)

A compact space is countably compact, and every countably compact perfectly normal space has a
base of cardinality at most the continuum
(`weightAtMostContinuum_of_countablyCompactSpace_of_perfectlyNormalSpace`, which passes to the
separation quotient and uses first countability with the countable chain condition). No
separation axiom is assumed.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8277

/-- TBE-OP-8277 is false: every compact perfectly normal space has weight at most `𝔠`. -/
theorem not_curated100Frontier8277 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8277 := by
  rintro ⟨X, _, _, _, h⟩
  exact h weightAtMostContinuum_of_countablyCompactSpace_of_perfectlyNormalSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp8277
