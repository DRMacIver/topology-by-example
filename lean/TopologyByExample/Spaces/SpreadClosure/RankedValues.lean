/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpreadClosure.Rows
public import TopologyByExample.Theorems.SpreadClosure.LocalWeight
public import TopologyByExample.Theorems.Door

/-!
# The ranked ultrafilter space

The continuum many uncoloured points are isolated. They have
the full cardinality of the space, and witness failure of both
the countable chain condition and the Toronto property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

namespace Ranked

instance : Nonempty Space := ⟨point (Classical.arbitrary Base)⟩

/-- The original cardinality is unchanged. -/
theorem card : #Space = 𝔠 := (mk_congr point.symm).trans card_base

/-- With CH the space has size ℵ₁. -/
theorem aleph_one_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) : #Space = ℵ₁ := card.trans h

/-- Without CH the space has larger cardinality. -/
theorem not_aleph_one (h : (𝔠 : Cardinal.{0}) ≠ ℵ₁) : #Space ≠ ℵ₁ :=
  fun he ↦ h (card.symm.trans he)

/-- Countable neighbourhoods give the required weight bound. -/
theorem weight : WeightAtMostContinuum Space := by
  have := locallyCountable
  exact weight_of_locallyCountable card.le

/-- Clopen separations in the ground space survive. -/
theorem separated : TotallySeparatedSpace Space := by
  refine totallySeparatedSpace_iff_exists_isClopen.mpr fun x y hxy ↦ ?_
  obtain ⟨U,hu,hx,hy⟩ := exists_isClopen_of_totally_separated (point.symm.injective.ne hxy)
  exact ⟨_,hu.preimage continuous_forget,hx,hy⟩

/-- An infinite compact subset would give one in the ground. -/
theorem anticompact : AnticompactSpace Space := by
  refine ⟨fun S hs ↦ ?_⟩
  exact (AnticompactSpace.finite_of_isCompact _
    (hs.image continuous_forget)).of_finite_image point.symm.injective.injOn

/-- Closures of open sets are open. -/
theorem extremal : ExtremallyDisconnected Space := Ultra.extremallyDisconnected

/-- Uncoloured points are isolated. -/
theorem isolated {x : Base} (hx : x ∈ clear) : IsOpen ({point x} : Set Space) := by
  have hn : ¬ ∃ a, assigned a = x := by
    rintro ⟨a,rfl⟩
    have he : some a.val.2 = none := (witness_colour a.val).symm.trans hx
    cases he
  intro y hy
  have he := point.injective (show point y = point x from hy)
  subst y
  exact mem_of_superset (singleton hn) fun _ h ↦ congrArg point h

/-- There is a full-sized family of isolated points. -/
theorem many_isolated :
    ∃ D : Set Space, #D = 𝔠 ∧ ∀ x ∈ D, IsOpen ({x} : Set Space) := by
  refine ⟨point '' clear,le_antisymm ((mk_set_le _).trans_eq card) ?_,?_⟩
  · exact many_clear.trans_eq (mk_image_eq_of_injOn _ _ point.injective.injOn).symm
  rintro _ ⟨x,hx,rfl⟩
  exact isolated hx

/-- The singletons of uncoloured points are an uncountable disjoint family. -/
theorem not_ccc : ¬ (∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable) := by
  intro h
  obtain ⟨D,hd,ho⟩ := many_isolated
  let f (x : Space) := ({x} : Set Space)
  have hc : D.Countable := by
    refine countable_of_injective_of_countable_image (f := f)
      (fun _ _ _ _ he ↦ singleton_injective he) (h _ ?_ ?_)
    · rintro _ ⟨x,hx,rfl⟩
      exact ⟨ho x hx,singleton_nonempty x⟩
    rintro _ ⟨x,_,rfl⟩ _ ⟨y,_,rfl⟩ hne
    exact disjoint_singleton.mpr (fun e ↦ hne (congrArg f e))
  exact aleph0_lt_continuum.not_ge (hd.symm.trans_le (mk_le_aleph0_iff.mpr hc))

/-- A full-sized discrete subspace cannot be homeomorphic to this space. -/
theorem not_toronto : ¬ TorontoSpace Space := by
  intro h
  obtain ⟨D,hd,ho⟩ := many_isolated
  obtain ⟨e⟩ := h.out D (Cardinal.eq.mp (card.trans hd.symm))
  have : DiscreteTopology Space := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
    have ha := (ho _ (e x).property).preimage (continuous_subtypeVal.comp e.continuous)
    convert ha using 1
    ext y
    exact (Subtype.val_injective.comp e.injective).eq_iff.symm
  exact not_normal inferInstance

end Ranked

end TopologyByExample.SpreadClosure
