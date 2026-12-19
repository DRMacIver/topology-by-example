/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.ScottCompactGenerators
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The P-space obstruction to a non-well-filtered d-space

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

namespace TopologyByExample.OpenProblems.Resolved.FilteredPSpace

/-- TBE-OP-10983. In a P-space the compact sets of a d-space have finite
generating sets in the specialisation order. -/
public theorem op10983 : ¬ FrontierMined.Curated100Frontier10983 := by
  rintro ⟨X, t, hd, hp, h⟩
  exact h wellFilteredSpace_of_dSpace_of_pSpace

assert_standard_axioms op10983

end TopologyByExample.OpenProblems.Resolved.FilteredPSpace
