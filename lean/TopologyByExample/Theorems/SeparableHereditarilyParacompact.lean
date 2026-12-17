/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Metacompactness
import Mathlib.Tactic.TypeStar

/-!
# A separable hereditarily paracompact space is hereditarily Lindelöf

Every open subspace of a separable space is separable, and it is paracompact, hence
metacompact. A separable metacompact space is Lindelöf, so every open subset is Lindelöf, which
makes the space hereditarily Lindelöf.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A separable, hereditarily paracompact space is hereditarily Lindelöf. No separation axiom is
needed. -/
theorem hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact {X : Type*}
    [TopologicalSpace X] [SeparableSpace X] [HereditarilyParacompactSpace X] :
    HereditarilyLindelofSpace X := by
  refine HereditarilyLindelofSpace.of_forall_isOpen fun s hs ↦ ?_
  have : SeparableSpace s := hs.isOpenEmbedding_subtypeVal.separableSpace
  have : ParacompactSpace s := HereditarilyParacompactSpace.out s
  have : LindelofSpace s := lindelofSpace_of_separableSpace_of_metacompactSpace
  exact isLindelof_iff_lindelofSpace.2 this

end TopologyByExample
