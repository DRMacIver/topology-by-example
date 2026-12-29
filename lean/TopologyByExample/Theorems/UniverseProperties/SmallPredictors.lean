/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Theorems.MillerProductPrinciples
import Mathlib.Data.Set.Finite.Lattice

/-!
# Small families of approximating sequences

For each sequence of subsets of the naturals, prescribe at most `ℵ₁` functions giving lengths of
initial segments. Under Miller approximation and `𝔠 = ℵ₂`, one family of at most `ℵ₁` sequences
suffices to approximate every real infinitely often for each of the prescribed lengths.

The enumeration argument is adapted from the proof in `UniverseProperties.NotApproximation`.
This file was written by Codex (OpenAI's AI model), using work by Claude (Anthropic's AI model),
under the direction of David R. MacIver.
-/

public section

open Cardinal Set

namespace TopologyByExample.SelectionPrinciples

/-- Under `𝔠 = ℵ₂`, Miller approximation gives a family of at most `ℵ₁` sequences such that every
real agrees with one of them to each prescribed length at arbitrarily large indices. -/
theorem MillerApproximation.exists_small_predictors (hA : MillerApproximation)
    (hc : 𝔠 = (ℵ_ 2 : Cardinal.{0})) {ι : Type} (hi : #ι ≤ ℵ₁) (b : (ℕ → Set ℕ) → ι → ℕ → ℕ) :
    ∃ Z : Set (ℕ → Set ℕ), #Z ≤ ℵ₁ ∧ ∀ x : Set ℕ, ∃ a ∈ Z,
      ∀ i N, ∃ n ≥ N, ∀ j < b a i n, (j ∈ x ↔ j ∈ a n) := by
  classical
  let I : Type := (𝔠 : Cardinal.{0}).ord.ToType
  have hI (i : I) : #(Iic i) ≤ ℵ₁ := by
    have h1 : #(Iio i) < 𝔠 := by simpa only [I, mk_ord_toType] using mk_Iio_lt i (by simp [I])
    have h2 : (ℵ_ 2 : Cardinal.{0}) = Order.succ ℵ₁ := by rw [succ_aleph, one_add_one_eq_two]
    replace h1 := Order.lt_succ_iff.mp (h1.trans_eq (hc.trans h2))
    rw [← insert_Iio]
    exact mk_insert_le.trans (add_le_of_le aleph0_lt_aleph_one.le h1
      (one_lt_aleph0.le.trans aleph0_lt_aleph_one.le))
  obtain ⟨e⟩ : Nonempty (I ≃ (ℕ → Set ℕ)) := Cardinal.eq.mp (by
    rw [mk_ord_toType, ← power_def, mk_set, mk_nat, two_power_aleph0, continuum_power_aleph0])
  obtain ⟨d⟩ : Nonempty (I ≃ (ℕ → ℕ)) := Cardinal.eq.mp (by
    rw [mk_ord_toType, ← power_def, mk_nat, aleph0_power_aleph0])
  let g (a : ℕ → Set ℕ) (p : ι × ℕ × ℕ) (n : ℕ) :=
    if n < p.2.1 then p.2.2 else b a p.1 n
  let F (a : ℕ → Set ℕ) : Set (ℕ → ℕ) := d '' Iic (e.symm a) ∪ range (g a)
  have hprod : #(ι × ℕ × ℕ) ≤ ℵ₁ := by
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le aleph0_lt_aleph_one.le hi (by simp)
  obtain ⟨c, hcF⟩ := hA F fun a ↦ (mk_union_le _ _).trans <|
    add_le_of_le aleph0_lt_aleph_one.le (mk_image_le.trans (hI _)) (mk_range_le.trans hprod)
  obtain ⟨δ, rfl⟩ := d.surjective c
  refine ⟨e '' Iic δ, mk_image_le.trans (hI δ), fun x ↦ ?_⟩
  obtain ⟨a, ha⟩ := hcF x
  have hlt : e.symm a < δ := by
    by_contra! h
    obtain ⟨n, hn, -⟩ := ha (d δ) (Or.inl ⟨δ, h, rfl⟩)
    exact hn.false
  refine ⟨a, ⟨e.symm a, hlt.le, e.apply_symm_apply a⟩, fun i N ↦ ?_⟩
  obtain ⟨m, hm⟩ := ((Finset.range N).finite_toSet.image (d δ)).bddAbove
  obtain ⟨n, hn, hx⟩ := ha (g a (i, N, m)) (Or.inr ⟨_, rfl⟩)
  by_cases hnN : n < N
  · simp only [g, hnN, ite_true] at hn
    exact ((hm ⟨n, Finset.mem_range.mpr hnN, rfl⟩).not_gt hn).elim
  · exact ⟨n, not_lt.mp hnN, by simpa only [g, hnN, ite_false] using hx⟩

end TopologyByExample.SelectionPrinciples
