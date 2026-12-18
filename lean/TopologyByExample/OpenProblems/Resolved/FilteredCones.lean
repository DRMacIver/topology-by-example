/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Theorems.FiniteUpperCones
import TopologyByExample.Crosswalk.AssertDecl

/-!
# TBE-OP-10209

The upper cones in the specialisation order are finite. Complete normality
separates incomparable points, so the space is well-filtered.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.FilteredCones

/-- The three properties in TBE-OP-10209 are incompatible. -/
public theorem op10209 : ¬ FrontierMined.Curated100Frontier10209 := by
  rintro ⟨X, t, h, hn, hw⟩
  exact hw (FiniteUpperCones.wellFiltered_of_completelyNormal hn)

assert_standard_axioms op10209

end TopologyByExample.OpenProblems.Resolved.FilteredCones
