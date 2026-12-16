/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactAbelian.SeparableQuotientDense
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Order.Zorn

/-!
# Independent binary matrices with no two disjoint dense sets of rows

Starting with a binary matrix realizing all finite column patterns, extend its columns to a
maximal independent family. If two disjoint sets of rows each realize all finite patterns,
the indicator of one of them could be added as another column. A reserve of continuum
many columns allows us to keep the original index set and all columns outside the reserve.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Function TopologicalSpace

namespace TopologyByExample.SeparableLevels

/-- A binary column, with one entry per natural number. -/
abbrev Column := ℕ → Bool

/-- On the columns indexed by `A`, the rows in `s` realize all finite patterns. -/
def Fills {I : Type} (f : I → Column) (A : Set I) (s : Set ℕ) : Prop :=
  ∀ F : Set I, F.Finite → F ⊆ A → ∀ p : I → Bool, ∃ n ∈ s, ∀ i ∈ F, f i n = p i

variable {I : Type} {A : Set I} {f : I → Column}

private theorem fills_image [Nonempty I] {s : Set ℕ} (h : Fills f A s) :
    Fills id (f '' A) s := by
  intro F hF hFA p
  obtain ⟨n, hn, he⟩ := h _ (hF.image (invFunOn f A))
    (image_subset_iff.mpr fun i hi ↦ by
      obtain ⟨a, ha, rfl⟩ := hFA hi
      exact invFunOn_apply_mem ha) (p ∘ f)
  refine ⟨n, hn, fun i hi ↦ ?_⟩
  obtain ⟨a, ha, rfl⟩ := hFA hi
  have hh := he _ (mem_image_of_mem _ hi)
  change f (invFunOn f A (f a)) n = p (f (invFunOn f A (f a))) at hh
  rw [invFunOn_apply_eq (f := f) ha] at hh
  exact hh

private theorem fills_injOn (h : Fills f A univ) : InjOn f A := by
  classical
  intro i hi j hj he
  obtain ⟨n, -, hn⟩ := h _ ((finite_singleton j).insert i)
    (insert_subset hi (singleton_subset_iff.mpr hj)) fun k ↦ decide (k = i)
  have h₁ := hn i (by simp)
  have h₂ := hn j (by simp)
  by_contra hh
  simp [he] at h₁
  simp [Ne.symm hh, h₁] at h₂

private theorem extend_columns {S : Set Column} (hS : Fills id S univ) :
    ∃ M, S ⊆ M ∧ Maximal (fun T ↦ Fills id T univ) M := by
  refine zorn_subset_nonempty {T | Fills id T univ} ?_ _ hS
  intro c hc hch hne
  refine ⟨⋃₀ c, ?_, fun _ ht ↦ subset_sUnion_of_mem ht⟩
  intro F hF hFA p
  obtain ⟨t, ht, hFt⟩ := hch.directedOn.exists_mem_subset_of_finite_of_subset_sUnion
    hne hF hFA
  exact hc ht F hF hFt p

private theorem common_row {M : Set Column} (hm : Maximal (fun T ↦ Fills id T univ) M)
    {s t : Set ℕ} (hs : Fills id M s) (ht : Fills id M t) : (s ∩ t).Nonempty := by
  classical
  by_contra he
  let c : Column := fun n ↦ decide (n ∈ s)
  have hc : Fills id (insert c M) univ := by
    intro F hF hFM p
    have hsub : F \ {c} ⊆ M := fun i hi ↦
      (mem_insert_iff.mp (hFM hi.1)).resolve_left hi.2
    cases hp : p c
    · obtain ⟨n, hn, h⟩ := ht _ hF.sdiff hsub p
      refine ⟨n, trivial, fun i hi ↦ ?_⟩
      by_cases heq : i = c
      · subst i
        simp [hp, c, show n ∉ s from fun hns ↦ he ⟨n, hns, hn⟩]
      exact h i ⟨hi, heq⟩
    · obtain ⟨n, hn, h⟩ := hs _ hF.sdiff hsub p
      refine ⟨n, trivial, fun i hi ↦ ?_⟩
      by_cases heq : i = c
      · subst i
        simp [hp, c, hn]
      exact h i ⟨hi, heq⟩
  have hcm : c ∈ M := hm.2 hc (subset_insert _ _) (mem_insert _ _)
  obtain ⟨n, hn, h⟩ := hs _ (finite_singleton c) (singleton_subset_iff.mpr hcm) fun _ ↦ false
  simpa [c, hn] using h c (mem_singleton c)

/-- Reassign only the reserved columns, preventing a split into two disjoint dense sets. -/
theorem reassign [Nonempty I] (hf : Fills f A univ) {B : Set I} (hBA : B ⊆ A)
    (hB : 𝔠 ≤ #B) : ∃ g : I → Column, Fills g A univ ∧
      (∀ i ∈ A \ B, g i = f i) ∧
      ∀ s t : Set ℕ, Fills g A s → Fills g A t → (s ∩ t).Nonempty := by
  classical
  obtain ⟨M, hM, hm⟩ := extend_columns (fills_image hf)
  let R := M \ f '' (A \ B)
  have hv : MapsTo f B R := by
    intro i hi
    refine ⟨hM (mem_image_of_mem _ (hBA hi)), ?_⟩
    rintro ⟨j, hj, he⟩
    exact hj.2 ((fills_injOn hf hj.1 (hBA hi) he).symm ▸ hi)
  have hl : #B ≤ #R :=
    Cardinal.mk_le_of_injective (f := fun i : B ↦ (⟨f i, hv i.property⟩ : R))
      fun i j h ↦ Subtype.ext (fills_injOn hf (hBA i.property) (hBA j.property)
        (congrArg Subtype.val h))
  have hu : #R ≤ 𝔠 := by
    refine (mk_set_le R).trans ?_
    rw [← power_def, mk_bool, mk_nat, two_power_aleph0]
  obtain ⟨e⟩ := Cardinal.eq.mp (le_antisymm hl (hu.trans hB))
  let g (i : I) := if h : i ∈ B then (e ⟨i, h⟩).val else f i
  have hgb {i} (hi : i ∈ B) : g i ∈ R := by
    simpa only [g, dite_eq_left hi] using (e ⟨i, hi⟩).property
  have hga {i} (hi : i ∈ A) (h : i ∉ B) : g i ∈ f '' (A \ B) :=
    ⟨i, ⟨hi, h⟩, by simp [g, h]⟩
  have hgi : InjOn g A := by
    intro i hi j hj hij
    by_cases hi' : i ∈ B
    · by_cases hj' : j ∈ B
      · simp only [g, dite_eq_left hi', dite_eq_left hj'] at hij
        exact congrArg Subtype.val (e.injective (Subtype.ext hij))
      exact ((hgb hi').2 (hij.symm ▸ hga hj hj')).elim
    by_cases hj' : j ∈ B
    · exact ((hgb hj').2 (hij ▸ hga hi hi')).elim
    simp only [g, dite_eq_right hi', dite_eq_right hj'] at hij
    exact fills_injOn hf hi hj hij
  have hgm : g '' A = M := by
    ext x
    constructor
    · rintro ⟨i, hi, rfl⟩
      by_cases h : i ∈ B
      · exact (hgb h).1
      exact hM (image_mono sdiff_subset (hga hi h))
    intro hx
    by_cases hh : x ∈ f '' (A \ B)
    · obtain ⟨i, hi, rfl⟩ := hh
      exact ⟨i, hi.1, by simp [g, hi.2]⟩
    obtain ⟨i, hi⟩ := e.surjective ⟨x, hx, hh⟩
    exact ⟨i, hBA i.property, by simpa [g] using congrArg Subtype.val hi⟩
  refine ⟨g, ?_, fun _ h ↦ by simp [g, h.2], ?_⟩
  · intro F hF hFA p
    have hmF : g '' F ⊆ M := by rw [← hgm]; exact image_mono hFA
    obtain ⟨n, hn, he⟩ := hm.1 _ (hF.image g) hmF (p ∘ invFunOn g A)
    refine ⟨n, hn, fun i hi ↦ ?_⟩
    simpa only [id_eq, comp_apply, hgi.leftInvOn_invFunOn (hFA hi)] using
      he _ (mem_image_of_mem _ hi)
  · intro s t hs ht
    apply common_row hm
    · rw [← hgm]
      exact fills_image hs
    rw [← hgm]
    exact fills_image ht

end TopologyByExample.SeparableLevels
