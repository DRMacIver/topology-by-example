/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpreadClosure.RigidGround

/-!
# The rigid ground before modifying the topology

The original Tychonoff example has countable π-weight.
The disjoint countably closed sets with a common adherent point
witness uncountable tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

/-- A family of disjoint countably closed sets with a common
adherent point prevents countable tightness. -/
theorem HasRows.not_tight {X : Type} [TopologicalSpace X] (h : HasRows X) :
    ¬ CountablyTightSpace X := by
  obtain ⟨H,hd,hc,x,hx⟩ := h
  intro ht
  have he (i : ℕ) : x ∈ H i := by
    obtain ⟨C,hs,hn,hh⟩ := ht.out _ _ (hx i)
    exact hc i C hs hn hh
  exact disjoint_left.mp (hd (show 0 ≠ 1 by decide)) (he 0) (he 1)

namespace FixedBase

/-- Every infinite subset accumulates in the layer of the empty label. -/
theorem countablyCompact : CountablyCompactSpace FixedBase := by
  refine isCountablyCompact_univ_iff.mp
    (isCountablyCompact_iff_infinite_subset_has_accPt.mpr fun S _ hs ↦ ?_)
  obtain ⟨x,-,hx⟩ := Spread.exists_accPt (ℓ := fixedMark) S hs ∅
  exact ⟨x,mem_univ _,hx⟩

/-- The retained common adherent point prevents countable tightness. -/
theorem not_tight : ¬ CountablyTightSpace FixedBase := fixed_rows.not_tight

/-- The example inherits complete regularity and Hausdorffness. -/
theorem tychonoff : CompletelyRegularSpace FixedBase ∧ T2Space FixedBase :=
  ⟨inferInstance,inferInstance⟩

/-- A dense subspace of a crowded Hausdorff space is crowded. -/
theorem crowded : ¬ HasIsolatedPoint FixedBase :=
  fun h ↦ hasIsolatedPoint_iff_not_perfectSpace.mp h inferInstance

/-- With CH the space has size ℵ₁. -/
theorem aleph_one_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) : #FixedBase = ℵ₁ := card_fixed.trans h

/-- Without CH the space has larger cardinality. -/
theorem not_aleph_one (h : (𝔠 : Cardinal.{0}) ≠ ℵ₁) : #FixedBase ≠ ℵ₁ :=
  fun he ↦ h (card_fixed.symm.trans he)

end FixedBase

end TopologyByExample.SpreadClosure
