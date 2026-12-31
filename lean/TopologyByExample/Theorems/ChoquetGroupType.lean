/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetGroup.Covers
public import TopologyByExample.Theorems.CountableTypeMaps
import TopologyByExample.Theorems.CountableTypeGdelta
import TopologyByExample.Theorems.QuotientFunctionSets
import TopologyByExample.Theorems.QuotientPointProperties
import TopologyByExample.Operators.KolmogorovQuotient

/-!
# Countable type in Lindelöf strongly Choquet groups

Work on the Hausdorff quotient to obtain Čech completeness and then
pull compact sets of countable character back to the original group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ChoquetGroup

open KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X]

/-- No separation axiom is needed for countable type. -/
theorem countableType [AdmitsTopologicalGroupStructure X] [LindelofSpace X]
    [StronglyChoquetSpace X] : CountableTypeSpace X := by
  have := admitsTopologicalGroupStructure (inferInstance : AdmitsTopologicalGroupStructure X)
  have := lindelofSpace_iff.mpr (inferInstance : LindelofSpace X)
  have := stronglyChoquet_iff.mpr (inferInstance : StronglyChoquetSpace X)
  have := cech_complete (G := SeparationQuotient X)
  exact countableType_iff.mp CountableTypeSpace.of_cechComplete

end TopologyByExample.ChoquetGroup
