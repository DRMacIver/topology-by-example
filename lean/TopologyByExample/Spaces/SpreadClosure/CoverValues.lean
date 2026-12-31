/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpreadClosure.Lindelof
public import TopologyByExample.Spaces.SpreadClosure.Patches
public import TopologyByExample.Spaces.SpreadClosure.Multiplicity
public import TopologyByExample.Spaces.SpreadClosure.Reflect

/-!
# Lindelöf obstructions for the space with finite labels

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

namespace Tagged

/-- The space has a point, since the ground space is infinite. -/
instance : Nonempty Tagged := ⟨tag fixedMark (Classical.arbitrary FixedBase)⟩

/-- Under CH the space has the first uncountable cardinality. -/
theorem aleph_one_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) : #Tagged = ℵ₁ := card.trans h

/-- Cardinality ℵ₁ would imply CH. -/
theorem not_aleph_one (h : (𝔠 : Cardinal.{0}) ≠ ℵ₁) : #Tagged ≠ ℵ₁ :=
  fun he ↦ h (card.symm.trans he)

/-- The two refinements turn the countably closed sets into
obstructions to finite covering dimension. -/
theorem not_finiteDimensional : ¬ FiniteDimensionalSpace Tagged := dimension_of_rows fixed_rows

/-- Homeomorphisms of the refined space act on the rigid ground. -/
theorem rigid : RigidSpace Tagged := SpreadClosure.rigid

/-- No point has a Lindelöf neighbourhood. -/
theorem not_locallyLindelof : ¬ LocallyLindelofSpace Tagged := by
  intro h
  obtain ⟨L,hL,hl⟩ := h.out (Classical.arbitrary Tagged)
  exact (lindelof_empty_interior hl).le (mem_interior_iff_mem_nhds.mpr hL)

/-- The regular image is countably compact, infinite and anticompact. -/
theorem not_almostLindelof : ¬ AlmostLindelofSpace Tagged := by
  intro h
  have hl := (h.image continuous_forget (tag fixedMark).symm.surjective).lindelof
  have hc : IsCountablyCompact (univ : Set FixedBase) := by
    refine isCountablyCompact_iff_infinite_subset_has_accPt.mpr fun S _ hs ↦ ?_
    obtain ⟨x,-,hx⟩ := Spread.exists_accPt (ℓ := fixedMark) S hs ∅
    exact ⟨x,mem_univ _,hx⟩
  exact infinite_univ (AnticompactSpace.finite_of_isCompact _
    (isLindelof_univ.isCompact hc))

end Tagged

end TopologyByExample.SpreadClosure
