/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Countable sets assigned to the pairs of a set of size `ℵ₂`

To each pair of elements of a set `B` of size `ℵ₂` one can assign a countable subset of a set `A` of
size `ℵ₁` such that, for every `x ∈ A`, a subset of `B` no pair of which is assigned a set
containing `x` has at most `ℵ₁` elements.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Resolved.OpenUltrafilterAssignment

/-- A well-ordered type in which all proper initial segments are countable has at most `ℵ₁`
elements. -/
theorem mk_le_aleph_one {A : Type} [LinearOrder A] [WellFoundedLT A]
    (h : ∀ a : A, (Iio a).Countable) : #A ≤ ℵ₁ := by
  by_contra! hA
  have h1 : (ω₁ : Ordinal.{0}) < typeLT A := by
    by_contra! hle
    have := card_le_card hle
    simp only [card_type, card_omega] at this
    exact this.not_gt hA
  obtain ⟨a, ha⟩ := typein_surj (α := A) (· < ·) h1
  have h2 : #(Iio a) = ℵ₁ := by
    have := congrArg card ha
    rwa [card_typein, card_omega] at this
  exact absurd (le_aleph0_iff_set_countable.2 (h a))
    (by rw [h2]; exact not_le.2 aleph0_lt_aleph_one)

/-- There is an uncountable set `A` and a set `B`, with countable subsets of `A` assigned to the
pairs of elements of `B`, such that no family of sets `S x ⊆ B` for `x ∈ A` covers `B` if `x` is not
in the set assigned to any pair of elements of `S x`. -/
theorem exists_badPairs : ∃ (A B : Type) (bad : B → B → Set A), Uncountable A ∧
    (∀ ξ η, (bad ξ η).Countable) ∧
    ∀ S : A → Set B, (∀ x, ∀ ξ ∈ S x, ∀ η ∈ S x, x ∉ bad ξ η) → ∃ ξ, ∀ x, ξ ∉ S x := by
  have hord (o : Cardinal.{0}) : ord #o.ord.ToType = typeLT o.ord.ToType := by simp
  let A := (ℵ₁ : Cardinal.{0}).ord.ToType
  let B := (ℵ_ 2 : Cardinal.{0}).ord.ToType
  have hA : #A = ℵ₁ := by simp [A]
  have hB : #B = ℵ_ 2 := by simp [B]
  have h12 : (ℵ₁ : Cardinal.{0}) < ℵ_ 2 := aleph_lt_aleph.2 one_lt_two
  have hsucc : (ℵ_ 2 : Cardinal.{0}) = Order.succ ℵ₁ := by
    rw [succ_aleph, one_add_one_eq_two]
  have hemb (η : B) : Nonempty (Iio η ↪ A) := by
    have h : #(Iio η) < ℵ_ 2 := (mk_Iio_lt η (hord _)).trans_eq hB
    exact (Cardinal.le_def _ _).1 ((Order.lt_succ_iff.1 (h.trans_eq hsucc)).trans hA.ge)
  let e (η : B) : Iio η ↪ A := (hemb η).some
  have hcount (x : A) : (Iio x).Countable := by
    have h : #(Iio x) < ℵ₁ := (mk_Iio_lt x (hord _)).trans_eq hA
    exact le_aleph0_iff_set_countable.1 (lt_aleph_one_iff.1 h)
  refine ⟨A, B, fun ξ η ↦ {x | ∃ h : ξ < η, x ≤ e η ⟨ξ, h⟩}, ?_, fun ξ η ↦ ?_, fun S hS ↦ ?_⟩
  · exact aleph0_lt_mk_iff.1 (hA ▸ aleph0_lt_aleph_one)
  · by_cases h : ξ < η
    · refine ((hcount (e η ⟨ξ, h⟩)).insert (e η ⟨ξ, h⟩)).mono ?_
      rintro x ⟨h', hx⟩
      exact (show x ≤ _ from hx).eq_or_lt
    · exact countable_empty.mono fun x ⟨h', _⟩ ↦ h h'
  · have hle (x : A) : #(S x) ≤ ℵ₁ := by
      refine mk_le_aleph_one fun η ↦ ?_
      refine Set.countable_iff_exists_injOn.2 ?_
      obtain ⟨f, hf⟩ := Set.countable_iff_exists_injOn.1 (hcount x)
      refine ⟨fun ξ ↦ if h : ξ.val < η.val then f (e η.val ⟨ξ.val, h⟩) else 0, ?_⟩
      have hlt (ξ : S x) (h : ξ.val < η.val) : e η.val ⟨ξ.val, h⟩ ∈ Iio x := by
        by_contra hx
        exact hS x ξ ξ.property η η.property ⟨h, not_lt.1 hx⟩
      intro ξ hξ ξ' hξ' heq
      have h1 : ξ.val < η.val := hξ
      have h2 : ξ'.val < η.val := hξ'
      simp only [h1, h2, dite_true] at heq
      have := (e η.val).injective (hf (hlt ξ h1) (hlt ξ' h2) heq)
      exact Subtype.ext (congrArg (fun z : Iio η.val ↦ z.val) this)
    by_contra! hcov
    have h1 : #B ≤ #A * ℵ₁ := by
      have h2 : (⋃ x, S x) = Set.univ := eq_univ_of_forall fun ξ ↦ mem_iUnion.2 (hcov ξ)
      rw [← mk_univ, ← h2]
      exact (mk_iUnion_le _).trans (mul_le_mul_right (ciSup_le' hle) _)
    rw [hA, hB, mul_eq_self aleph0_lt_aleph_one.le] at h1
    exact h1.not_gt h12

end TopologyByExample.OpenProblems.Resolved.OpenUltrafilterAssignment

end
