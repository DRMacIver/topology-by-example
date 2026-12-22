/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Spaces.RswOnePoint

/-!
# Three dimension questions witnessed by one compactification

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.FrontierMined

open RswOnePoint

/-- TBE-OP-11331. Compact subsets are closed, so sequential limits are unique. -/
theorem rswOnePoint_11331 : RankedTriple0335 := by
  have := kc
  exact ⟨Space, inferInstance, not_countableDimensional, ⟨1, dimension.out⟩,
    uniqueSequentialLimitsSpace_of_kcSpace⟩

/-- TBE-OP-11347. The isolated points allow semi-Hausdorff separation. -/
theorem rswOnePoint_11347 : RankedTriple0417 :=
  ⟨Space, inferInstance, not_countableDimensional, dimension, semiHausdorff⟩

/-- TBE-OP-11455. Retracts are compact images, hence closed. -/
theorem rswOnePoint_11455 : RankedTriple0799 := by
  have := kc
  exact ⟨Space, inferInstance, compact_kc_closedRetracts, not_countableDimensional, dimension⟩

end TopologyByExample.OpenProblems.FrontierMined
