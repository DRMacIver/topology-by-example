/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WellOrderUpperSets
public import TopologyByExample.Theorems.PairDensity
public import TopologyByExample.Theorems.Door

/-!
# Lower sets in the successor of the continuum

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.LowerOrdinal

/-- The initial ordinal of the successor of the continuum. -/
abbrev I := (Order.succ Cardinal.continuum.{0}).ord.ToType

/-- The initial ordinal of the successor of the continuum, with all lower sets open. -/
abbrev Space := Topology.WithUpperSet Iᵒᵈ

/-- There are points because the continuum is nonzero. -/
theorem nonempty : Nonempty Space := UpperSetSupercontinuumOrdinal.nonempty

/-- The lower sets of a well order are themselves well ordered by inclusion. -/
theorem artinian : ArtinianSpace Space := by
  let : LinearOrder Spaceᵒᵈ := inferInstanceAs (LinearOrder I)
  have : WellFoundedLT Spaceᵒᵈ := inferInstanceAs (WellFoundedLT I)
  exact ArtinianSpace.of_lower (X := Spaceᵒᵈ) fun U ↦
    fun {_ _} h hx ↦ ((Topology.IsUpperSet.isOpen_iff_isUpperSet (α := Space)).mp
      U.isOpen) h hx

/-- Each principal initial segment is required in any basis. -/
theorem weight : ¬WeightAtMostContinuum Space := by
  apply not_weightAtMostContinuum_withUpperSet Iᵒᵈ
  change 𝔠 < #I
  rw [mk_ord_toType]
  exact Order.lt_succ _

end TopologyByExample.LowerOrdinal
