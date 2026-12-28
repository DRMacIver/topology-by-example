/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.SequentialBRules
import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.Separation

/-!
# Topological properties of universes: two short rules

The rules `A => SA` and `SZ => K`. A sequential compact Hausdorff space is sequentially compact. A
hereditarily separable compact Hausdorff space is countably tight and has countable spread; if it is
hereditarily Lindelöf, then it is perfectly normal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open UniverseProperty

/-- Rule `A => SA`: a sequential compact Hausdorff space is sequentially compact. -/
theorem A_imp_SA (h : A) : SA := fun X _ _ _ _ ↦ by
  have := h X inferInstance inferInstance inferInstance
  exact CompactHausdorff.seqCompactSpace_of_compactSpace_t2_sequentialSpace

/-- Rule `SZ => K`: a hereditarily separable compact Hausdorff space is countably tight and has
countable spread. -/
theorem SZ_imp_K (h : SZ) : K := fun X _ _ _ _ ↦ by
  have := h X inferInstance inferInstance CompactHausdorff.hereditarilySeparable_countablyTight
    countableSpread_of_hereditarilySeparable
  exact perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

end TopologyByExample.UniversePrinciple
