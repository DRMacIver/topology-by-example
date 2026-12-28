/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.Resolved.AddedPoint
import TopologyByExample.Theorems.Separation

/-!
# A perfectly normal Lindelöf space of uncountable tightness

Forget the group structure on the example in Deklan Webster's solution to
TBE-OP-9221. Regularity and hereditary Lindelöfness give perfect normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved

/-- TBE-OP-7892. The group witnessing TBE-OP-9221 has the required underlying space. -/
public theorem lindelof_perfectlyNormal_not_countablyTight :
    FrontierMined.Curated100Frontier7892 := by
  obtain ⟨X, t, hg, hl, ht⟩ := AddedPoint.op9221
  obtain ⟨_, _⟩ := hg.out
  exact ⟨X, t, inferInstance,
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace, ht⟩

end TopologyByExample.OpenProblems.Resolved
