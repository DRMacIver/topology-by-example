/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.Spaces.OmegaOne

/-!
# Exponential separability of `P`-spaces of countable extent under the Continuum Hypothesis

Let `ℱ` be a countable family of closed subsets of a `T₁` `P`-space `X` of countable extent.
Under the Continuum Hypothesis the subfamilies of `ℱ` can be listed as `R α`, `α < ω₁`; choose a
point in the intersection of each `R α` whose intersection is not empty. If no countable set is
strongly dense in `ℱ`, then for every `α` there is a point `x α` such that the members of `ℱ`
containing it have no common point among those chosen for `R β`, `β < α`. Since the extent is
countable, some point `y` has uncountably many `x α` in each of its neighbourhoods. The members
of `ℱ` which do not contain `y` miss a neighbourhood of `y`, and this gives a contradiction.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ExpSeparableCH

open QagtPartQ3

variable {X : Type} [TopologicalSpace X]

/-- Countable subsets of a `T₁` `P`-space are closed. -/
theorem isClosed_of_countable [T1Space X] (hP : IsPSpace X) {C : Set X} (hC : C.Countable) :
    IsClosed C := by
  rcases C.eq_empty_or_nonempty with rfl | hne
  · exact isClosed_empty
  obtain ⟨e, rfl⟩ := hC.exists_eq_range hne
  have h := hP (fun n ↦ {e n}ᶜ) fun n ↦ isOpen_compl_singleton
  rw [← compl_iUnion, isOpen_compl_iff, iUnion_singleton_eq_range] at h
  exact h

/-- A closed discrete subset of a space of countable extent is countable. -/
theorem countable_of_isDiscrete (he : topExtent X ≤ ℵ₀) {D : Set X} (h1 : IsClosed D)
    (h2 : IsDiscrete D) : D.Countable := by
  rw [← le_aleph0_iff_set_countable]
  have hb : BddAbove {κ : Cardinal.{0} | ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ #D = κ} := by
    refine ⟨#X, ?_⟩
    rintro _ ⟨E, -, -, rfl⟩
    exact mk_set_le E
  exact (le_csSup hb ⟨D, h1, h2, rfl⟩).trans he

/-- An `ω₁`-sequence in a `T₁` `P`-space of countable extent has a point each neighbourhood of
which contains uncountably many terms. -/
theorem exists_complete [T1Space X] (hP : IsPSpace X) (he : topExtent X ≤ ℵ₀)
    (x : OmegaOne → X) : ∃ y, ∀ W, IsOpen W → y ∈ W → ¬ {α | x α ∈ W}.Countable := by
  by_contra! h
  choose W hW hy hc using h
  have h1 : ∀ y, ∃ O, IsOpen O ∧ y ∈ O ∧ O ∩ range x ⊆ {y} := fun y ↦ by
    refine ⟨W y ∩ (x '' {α | x α ∈ W y} \ {y})ᶜ, (hW y).inter
      (isClosed_of_countable hP (((hc y).image x).mono sdiff_subset)).isOpen_compl,
      ⟨hy y, fun h ↦ h.2 rfl⟩, ?_⟩
    rintro _ ⟨⟨h1, h2⟩, α, rfl⟩
    by_contra h3
    exact h2 ⟨mem_image_of_mem x h1, h3⟩
  have h2 : IsClosed (range x) := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro y hyx
    obtain ⟨O, hO, hyO, h⟩ := h1 y
    exact ⟨O, fun z hz hzx ↦ hyx (h ⟨hz, hzx⟩ ▸ hzx), hO, hyO⟩
  have h3 : IsDiscrete (range x) := isDiscrete_iff_forall_mem_exists_isOpen.2 fun y hyx ↦ by
    obtain ⟨O, hO, hyO, h⟩ := h1 y
    exact ⟨O, hO, h.antisymm (singleton_subset_iff.2 ⟨hyO, hyx⟩)⟩
  have h4 := countable_of_isDiscrete he h2 h3
  have h5 : (Set.univ : Set OmegaOne).Countable := by
    refine (h4.biUnion fun y _ ↦ hc y).mono fun α _ ↦ ?_
    exact mem_biUnion (mem_range_self α) (hy (x α))
  have h6 := (countable_univ_iff.1 h5)
  have h7 : #OmegaOne = ℵ₁ := by rw [OmegaOne, mk_toType, Ordinal.card_omega]
  exact (aleph0_lt_aleph_one.trans_eq h7.symm).not_ge (mk_le_aleph0_iff.2 h6)

/-- **TBE-OP-3177**, positive answer under the Continuum Hypothesis. -/
theorem op3177 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    TkachukPSpaceCountableExtentIsExpSeparable := by
  intro X _ _ hP he ℱ hℱ hcl
  have h7 : #OmegaOne = ℵ₁ := by rw [OmegaOne, mk_toType, Ordinal.card_omega]
  have : Countable ℱ := hℱ.to_subtype
  have h1 : #(Set ℱ) ≤ #OmegaOne := by
    rw [h7, ← hCH, mk_set]
    exact (power_le_power_left two_ne_zero mk_le_aleph0).trans_eq two_power_aleph0
  obtain ⟨g⟩ := h1
  let R : OmegaOne → Set (Set X) := fun α ↦ Subtype.val '' Function.invFun g α
  have hR : ∀ S ⊆ ℱ, ∃ α, R α = S := fun S hS ↦ by
    refine ⟨g (Subtype.val ⁻¹' S), ?_⟩
    simp only [R, Function.leftInverse_invFun g.injective _]
    rw [Subtype.image_preimage_coe, inter_eq_right.2 hS]
  by_contra! hA
  have h2 : ∀ α, ∃ p : X, (⋂₀ R α).Nonempty → p ∈ ⋂₀ R α := fun α ↦ by
    by_cases h : (⋂₀ R α).Nonempty
    · exact ⟨h.some, fun _ ↦ h.some_mem⟩
    · have h3 := hA ∅ countable_empty
      simp only [IsStronglyDenseIn, not_forall] at h3
      obtain ⟨S, -, ⟨z, -⟩, -⟩ := h3
      exact ⟨z, fun h4 ↦ (h h4).elim⟩
  choose p hp using h2
  have h3 : ∀ α, ∃ x : X, ∀ β < α, p β ∉ ⋂₀ {F ∈ ℱ | x ∈ F} := fun α ↦ by
    have h := hA (p '' Iio α) ((OmegaOne.countable_Iio α).image p)
    simp only [IsStronglyDenseIn, not_forall] at h
    obtain ⟨S, hS, ⟨x, hx⟩, h⟩ := h
    refine ⟨x, fun β hβ h4 ↦ h ⟨p β, mem_image_of_mem p hβ, fun F hF ↦ ?_⟩⟩
    exact h4 F ⟨hS hF, hx F hF⟩
  choose x hx using h3
  obtain ⟨y, hy⟩ := exists_complete hP he x
  obtain ⟨β, hβ⟩ := hR {F ∈ ℱ | y ∈ F} fun F hF ↦ hF.1
  have h4 : IsClosed (⋃₀ {F ∈ ℱ | y ∉ F}) := by
    rcases {F ∈ ℱ | y ∉ F}.eq_empty_or_nonempty with h | hne
    · rw [h, sUnion_empty]
      exact isClosed_empty
    obtain ⟨e, h⟩ := (hℱ.mono (sep_subset ℱ fun F ↦ y ∉ F)).exists_eq_range hne
    have h5 := hP (fun n ↦ (e n)ᶜ) fun n ↦
      (hcl _ (h.symm.subset (mem_range_self n)).1).isOpen_compl
    rw [← compl_iUnion, isOpen_compl_iff, ← sUnion_range, ← h] at h5
    exact h5
  have h5 := hy _ h4.isOpen_compl fun h ↦ by
    obtain ⟨F, hF, hyF⟩ := h
    exact hF.2 hyF
  obtain ⟨α, hα, hβα⟩ : ∃ α, x α ∈ (⋃₀ {F ∈ ℱ | y ∉ F})ᶜ ∧ β < α := by
    by_contra! h
    exact h5 ((OmegaOne.countable_Iic β).mono fun α hα ↦ h α hα)
  refine hx α β hβα fun F hF ↦ hp β ⟨y, ?_⟩ F ?_
  · rw [hβ]
    exact fun F hF ↦ hF.2
  · rw [hβ]
    refine ⟨hF.1, by_contra fun h ↦ hα ⟨F, ⟨hF.1, h⟩, hF.2⟩⟩

end TopologyByExample.OpenProblems.Resolved.ExpSeparableCH

end
