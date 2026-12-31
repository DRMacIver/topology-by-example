/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Tactic.TypeStar

/-!
# Closing a set under arrays indexed by initial segments

If the continuum is indexed by a well-order whose proper initial segments
have at most continuum many subsets, one can close a set of size continuum
under operations on countable lists indexed by any of those segments.
A diagonal argument ensures each input appears by a single stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set
open Cardinal hiding univ

namespace TopologyByExample.ContinuumPartition

universe u

variable {I : Type} [LinearOrder I] {Y : Type u}
  (hi : #I = 𝔠) (hb : ∀ i : I, 2 ^ #(Iio i) ≤ 𝔠)

include hi hb

/-- At most continuum many sequences of elements of a small set, allowing
every proper initial segment for the index set. -/
theorem code_bound (hd : #Y ≤ 𝔠) : #(Σ i : I, Iio i → Y) ≤ 𝔠 := by
  rw [mk_sigma]
  refine (Cardinal.sum_le_sum _ (fun _ : I ↦ (𝔠 : Cardinal.{u})) ?_).trans ?_
  · intro i
    rw [mk_arrow, lift_uzero]
    refine (power_le_power_right hd).trans ?_
    rw [← two_power_aleph0, ← power_mul]
    rcases le_total (lift.{u} #(Iio i)) ℵ₀ with h | h
    · exact power_le_power_left two_ne_zero
        ((mul_le_mul_right h ℵ₀).trans_eq (mul_eq_self le_rfl))
    · rw [mul_eq_right h h aleph0_ne_zero]
      have hl := lift_le.{u}.mpr (hb i)
      rw [lift_power, lift_ofNat, lift_continuum] at hl
      exact hl.trans_eq two_power_aleph0.symm
  · rw [Cardinal.sum_const, lift_uzero, hi, lift_continuum, mul_eq_self aleph0_le_continuum]

variable {J : Type} [Countable J]

private theorem arrays (hd : #Y ≤ 𝔠) : #(Σ i : I, Iio i → J → Y) ≤ 𝔠 := by
  apply code_bound hi hb
  rw [mk_arrow, lift_uzero]
  refine (power_le_power_right hd).trans ((power_le_power_left ?_ ?_).trans_eq
    continuum_power_aleph0)
  · exact (aleph0_pos.trans_le aleph0_le_continuum).ne'
  · exact lift_le_aleph0.mpr mk_le_aleph0

private theorem bounded_array (hm : ∀ i : I, ∃ k, i < k)
    (i : I) (f : Iio i → J → I) : ∃ k : I, ∀ a b, f a b < k := by
  classical
  let T := Iio i → J → I
  have h : #T ≤ #I :=
    (mk_le_of_injective (f := fun t : T ↦ (⟨i, t⟩ : Σ i : I, Iio i → J → I))
      (fun _ _ he ↦ eq_of_heq (Sigma.mk.inj he).2)).trans
      ((arrays hi hb hi.le).trans_eq hi.symm)
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp h
  have step (a : Iio i) (b : J) : ∃ r : I, ∀ t : T, e t < f a b → t a b ≠ r := by
    let S := {t : T // e t < f a b}
    have hl : #S < #I := by
      refine (mk_le_of_injective (f := fun t : S ↦ (⟨e t.val, t.property⟩ : Iio (f a b)))
        (fun _ _ h ↦ Subtype.ext (e.injective <| congrArg Subtype.val h))).trans_lt ?_
      exact (cantor _).trans_le ((hb _).trans_eq hi.symm)
    by_contra! hn
    exact hl.not_ge (mk_le_of_surjective (f := fun t : S ↦ t.val a b) fun r ↦ by
      obtain ⟨t, ht, he⟩ := hn r
      exact ⟨⟨t, ht⟩, he⟩)
  choose g hg using step
  obtain ⟨k, hk⟩ := hm (e g)
  refine ⟨k, fun a b ↦ ?_⟩
  by_contra! hle
  exact hg a b g (hk.trans_le hle) rfl

omit hi hb in
private theorem union_bound {A : Type} (ha : #A ≤ 𝔠)
    (F : A → Set Y) (hf : ∀ a, #(F a) ≤ 𝔠) : #(⋃ a, F a) ≤ 𝔠 := by
  have h := mk_iUnion_le_lift F
  simp only [lift_uzero] at h
  exact h.trans (mul_le_of_le aleph0_le_continuum
    ((lift_le.mpr ha).trans_eq lift_continuum) (ciSup_le' hf))

/-- A set of size at most continuum containing a given element and closed
under one operation on arrays with an initial-segment and a countable index. -/
theorem exists_hull [WellFoundedLT I] (hm : ∀ i : I, ∃ k, i < k)
    (F : ∀ i : I, (Iio i → J → Y) → Set Y)
    (hf : ∀ i f, #(F i f) ≤ 𝔠) (y : Y) :
    ∃ H : Set Y, y ∈ H ∧ #H ≤ 𝔠 ∧ ∀ i f, (∀ a b, f a b ∈ H) → F i f ⊆ H := by
  classical
  let G (D : Set Y) :=
    insert y (⋃ c : Σ i : I, Iio i → J → D, F c.1 (fun a b ↦ c.2 a b))
  have size (D : Set Y) (hd : #D ≤ 𝔠) : #(G D) ≤ 𝔠 := by
    refine mk_insert_le.trans (add_le_of_le aleph0_le_continuum ?_
      (one_le_aleph0.trans aleph0_le_continuum))
    exact (mk_iUnion_le _).trans (mul_le_of_le aleph0_le_continuum
      (arrays hi hb hd) (ciSup_le' fun c ↦ hf ..))
  let H : I → Set Y := wellFounded_lt.fix fun i old ↦ G (⋃ a : Iio i, old a a.property)
  have eq (i : I) : H i = G (⋃ a : Iio i, H a.val) := WellFounded.fix_eq _ _ _
  have hc (i : I) : #(H i) ≤ 𝔠 := by
    apply wellFounded_lt.induction i
    intro j ih
    rw [eq]
    exact size _ (union_bound ((cantor _).le.trans (hb j)) _ (fun a ↦ ih _ a.property))
  have : Nonempty I := mk_ne_zero_iff.mp (hi ▸ (aleph0_pos.trans_le aleph0_le_continuum).ne')
  obtain ⟨k⟩ := this
  refine ⟨⋃ i, H i, mem_iUnion.mpr ⟨k, ?_⟩, union_bound hi.le _ hc, ?_⟩
  · rw [eq]
    exact mem_insert _ _
  intro i f h
  choose q hq using fun a b ↦ mem_iUnion.mp (h a b)
  obtain ⟨j, hj⟩ := bounded_array hi hb hm i q
  refine Subset.trans ?_ (subset_iUnion H j)
  rw [eq]
  let D := ⋃ a : Iio j, H a.val
  let g (a : Iio i) (b : J) : D :=
    ⟨f a b, mem_iUnion.mpr ⟨⟨q a b, hj a b⟩, hq a b⟩⟩
  exact Subset.trans (subset_iUnion (fun c : Σ i : I, Iio i → J → D ↦
    F c.1 (fun a b ↦ (c.2 a b).val)) ⟨i, g⟩) (subset_insert _ _)

end TopologyByExample.ContinuumPartition
