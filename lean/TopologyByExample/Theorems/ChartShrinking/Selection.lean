/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartShrinking.Fresh

/-!
# Point-countable covers of subsets in spaces of countable extent

If no countable family suffices, successively choose ω₁ points with
pairwise disjoint lists of cover members. Countable extent rules this
out in a T₁ space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartShrinking

variable {X : Type*} [TopologicalSpace X] {U : Set (Set X)} {Z : Set X}

/-- On any subset of the countable multiplicity locus, countably many
members of the open cover suffice. The subset need not be closed. -/
theorem select_low [T1Space X]
    (he : ∀ A : Set X, ¬ A.Countable → ∃ x, AccPt x (𝓟 A))
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) (hz : Z ⊆ low U) :
    ∃ A ⊆ U, A.Countable ∧ Z ⊆ ⋃₀ A := by
  by_contra! hn
  let P (_ : OmegaOne) (S : Set (Set X)) := ∃ x ∈ Z, S = {u ∈ U | x ∈ u}
  have hp (a) (B : Set (Set X)) (hb : B.Countable) :
      ∃ S, S.Countable ∧ Disjoint S B ∧ P a S := by
    obtain ⟨x, hx, hxb⟩ :=
      not_subset.mp (hn (U ∩ B) inter_subset_left (hb.mono inter_subset_right))
    refine ⟨_, hz hx, disjoint_left.mpr ?_, x, hx, rfl⟩
    rintro u ⟨hu, hxu⟩ hub
    exact hxb (mem_sUnion.mpr ⟨u, ⟨hu, hub⟩, hxu⟩)
  obtain ⟨A, ha, hs⟩ := disjoint_choices P hp
  choose f _ hf using ha
  have h (u) (hu : u ∈ U) (a b) (ha : f a ∈ u) (hb : f b ∈ u) : a = b :=
    hs u (show u ∈ A a by rw [hf a]; exact ⟨hu, ha⟩)
      (show u ∈ A b by rw [hf b]; exact ⟨hu, hb⟩)
  have hi : Injective f := by
    intro a b hab
    obtain ⟨u, hu, ha⟩ := Refinements.member hc (f a)
    exact h u hu a b ha (hab ▸ ha)
  obtain ⟨x, hx⟩ := he (range f) (fun hr ↦
    not_countable (α := OmegaOne)
      (countable_univ_iff.mp ((hr.preimage hi).mono
        (show univ ⊆ f ⁻¹' range f from fun a _ ↦ mem_range_self a))))
  obtain ⟨u, hu, hxu⟩ := Refinements.member hc x
  obtain ⟨_, ⟨hau, a, rfl⟩, hax⟩ := accPt_iff_nhds.mp hx _ ((ho u hu).mem_nhds hxu)
  have hm := ((ho u hu).inter (isClosed_singleton (x := f a)).isOpen_compl).mem_nhds
    (show x ∈ u ∩ {f a}ᶜ from ⟨hxu, Ne.symm hax⟩)
  obtain ⟨_, ⟨⟨hbu, hba⟩, b, rfl⟩, _⟩ := accPt_iff_nhds.mp hx _ hm
  exact hba (congrArg f (h u hu b a hbu hau))

/-- Shrink the part of a cover on a closed subset of its countable
multiplicity locus. -/
theorem shrink_low [NormalSpace X] [T1Space X] [CountablyParacompactSpace X]
    (he : ∀ A : Set X, ¬ A.Countable → ∃ x, AccPt x (𝓟 A))
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) (hz : Z ⊆ low U) (hzc : IsClosed Z) :
    ShrinksOn U Z := by
  obtain ⟨A, ha, ht, hA⟩ := select_low he ho hc hz
  exact shrinksOn_of_countable ho hzc ha ht hA

end TopologyByExample.ChartShrinking
