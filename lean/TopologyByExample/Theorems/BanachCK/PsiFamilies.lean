/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.PsiCopies

/-!
# The cardinal obstruction to isomorphism for compactified Ψ-spaces

For an infinite cardinal κ no larger than the continuum, there are at least
two to the power κ many almost disjoint families of size κ within one
fixed family. When that power exceeds the continuum, the function spaces
of the compactifications cannot all be quotients of one of them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set
open Cardinal hiding univ

namespace TopologyByExample

/-- Index subsets of size κ by the entire power set of κ. -/
theorem SetTheory.exists_injective_subfamilies {X : Type} {κ : Cardinal.{0}}
    (hκ : ℵ₀ ≤ κ) {D : Set X} (hd : κ ≤ #D) :
    ∃ B : Set κ.out → Set X, Function.Injective B ∧ (∀ i, B i ⊆ D) ∧ ∀ i, #(B i) = κ := by
  have he : #(κ.out ⊕ κ.out) ≤ #D := by
    simpa only [mk_sum, lift_id, mk_out, Cardinal.add_eq_self hκ] using hd
  obtain ⟨e⟩ := he
  let f (t : κ.out ⊕ κ.out) := (e t).val
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  let B (s : Set κ.out) := range (f ∘ Sum.inl) ∪ (f ∘ Sum.inr) '' s
  have test (s : Set κ.out) (x : κ.out) : f (Sum.inr x) ∈ B s ↔ x ∈ s := by
    constructor
    · rintro (⟨y, hy⟩ | ⟨y, hy, h⟩)
      · exact (Sum.inl_ne_inr (hf hy)).elim
      exact Sum.inr.inj (hf h) ▸ hy
    exact fun hx ↦ Or.inr ⟨x, hx, rfl⟩
  have sub (i : Set κ.out) : B i ⊆ range f := by
    rintro _ (⟨x, rfl⟩ | ⟨x, -, rfl⟩)
    · exact ⟨Sum.inl x, rfl⟩
    exact ⟨Sum.inr x, rfl⟩
  refine ⟨B, ?_, fun i ↦ (sub i).trans (range_subset_iff.mpr fun t ↦ (e t).property), ?_⟩
  · intro i j h
    ext x
    rw [← test i x, ← test j x, h]
  intro i
  apply le_antisymm
  · have h : #(range f) ≤ κ := by
      refine mk_range_le.trans ?_
      simp only [mk_sum, lift_id, mk_out, Cardinal.add_eq_self hκ, le_refl]
    exact (mk_le_mk_of_subset (sub i)).trans h
  · have h : κ ≤ #(range (f ∘ Sum.inl)) := by
      simpa only [mk_out, lift_id] using (mk_range_eq_of_injective
        (hf.comp Sum.inl_injective)).ge
    exact h.trans (mk_le_mk_of_subset subset_union_left)

namespace PsiSpace

open CardinalCharacteristics

variable {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (hc : κ ≤ 𝔠)

include hκ hc in
/-- The power set of κ indexes different almost disjoint families of size κ
inside a single almost disjoint family. -/
theorem exists_ad_subfamilies :
    ∃ D : Set (Set ℕ), CardinalCharacteristics.IsAlmostDisjointFamily D ∧
      ∃ B : Set κ.out → Set (Set ℕ), Function.Injective B ∧
        (∀ i, B i ⊆ D) ∧ ∀ i, #(B i) = κ := by
  obtain ⟨D, hD, hcard⟩ := exists_mad_family_card_continuum
  exact ⟨D, hD.2.1, SetTheory.exists_injective_subfamilies hκ (hc.trans_eq hcard.symm)⟩

include hκ hc in
/-- If all the function spaces of size-κ families are quotients of one
another, two to the power κ cannot exceed the continuum. -/
theorem power_le_of_all_surjective
    (he : ∀ A B : Set (Set ℕ), CardinalCharacteristics.IsAlmostDisjointFamily A →
      CardinalCharacteristics.IsAlmostDisjointFamily B → #A = κ → #B = κ →
      ∃ T : C(OnePoint (PsiSpace A), ℝ) →L[ℝ] C(OnePoint (PsiSpace B), ℝ),
        Function.Surjective T) :
    2 ^ κ ≤ 𝔠 := by
  obtain ⟨D, hd, B, hb, hs, hm⟩ := exists_ad_subfamilies hκ hc
  have h := mk_le_continuum_of_surjective_onePoint hd (hd.of_subset (hs ∅)) hs hb
    fun i ↦ he _ _ (hd.of_subset (hs ∅)) (hd.of_subset (hs i)) (hm ∅) (hm i)
  simpa only [mk_set, mk_out] using h

include hκ hc in
/-- When all function spaces at size κ are isomorphic, the power is exactly
the continuum. -/
theorem power_eq_of_all_isomorphic
    (he : ∀ A B : Set (Set ℕ), CardinalCharacteristics.IsAlmostDisjointFamily A →
      CardinalCharacteristics.IsAlmostDisjointFamily B → #A = κ → #B = κ →
      Nonempty (C(OnePoint (PsiSpace A), ℝ) ≃L[ℝ] C(OnePoint (PsiSpace B), ℝ))) :
    2 ^ κ = 𝔠 := by
  refine le_antisymm (power_le_of_all_surjective hκ hc ?_)
    (two_power_aleph0.ge.trans (power_le_power_left two_ne_zero hκ))
  intro A B ha hb hA hB
  obtain ⟨e⟩ := he A B ha hb hA hB
  exact ⟨e.toContinuousLinearMap, e.surjective⟩

end PsiSpace

end TopologyByExample
