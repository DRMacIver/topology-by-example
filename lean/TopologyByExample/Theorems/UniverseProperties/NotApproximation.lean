/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Theorems.MillerProductPrinciples
import TopologyByExample.Theorems.UniverseProperties.TwoColumnNull
import all TopologyByExample.Theorems.UniverseProperties.TwoColumnNull

/-!
# Failure of the approximation principle

Suppose that `𝔠 = ℵ₂` and that, for some bounds `H n`, every family of `ℵ₁` functions has a
function below `H` which is eventually different from all of them. Then the approximation principle
for Menger products fails. The hypothesis holds if `cov(𝒩) > ℵ₁`, since a random function below
`2 ^ n` is eventually different from any given function.

List the sequences of sets and the functions from `ℕ` to `ℕ` in order type `ω₂`. The family assigned
to a sequence consists of the functions listed before it and of countably many functions which are
almost everywhere equal to a fixed function `h`. Given the function `d δ`, code by a set of naturals
a function which is eventually different from those coded by the sequences listed before `δ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set Filter
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.SelectionPrinciples

/-- If `𝔠 = ℵ₂` and every `ℵ₁` functions have a function below `H` which is eventually different
from all of them, then the approximation principle fails. -/
theorem not_millerApproximation_of_eventuallyDifferent (hc : 𝔠 = (ℵ_ 2 : Cardinal.{0}))
    (H : ℕ → ℕ) (hH : ∀ W : Set (ℕ → ℕ), #W ≤ ℵ₁ →
      ∃ z : ℕ → ℕ, (∀ n, z n < H n) ∧ ∀ w ∈ W, ∀ᶠ n in atTop, z n ≠ w n) :
    ¬MillerApproximation := by
  classical
  intro hA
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
  -- The function coded by a sequence of sets.
  let w (a : ℕ → Set ℕ) (n : ℕ) : ℕ :=
    if h : ∃ k < H n, Nat.pair n k ∈ a n then h.choose else 0
  let h (n : ℕ) : ℕ := Nat.pair n (H n)
  let g (p : ℕ × ℕ) (n : ℕ) : ℕ := if n < p.1 then p.2 else h n
  let F (a : ℕ → Set ℕ) : Set (ℕ → ℕ) := d '' Iic (e.symm a) ∪ range g
  obtain ⟨c, hcF⟩ := hA F fun a ↦ (mk_union_le _ _).trans <|
    add_le_of_le aleph0_lt_aleph_one.le (mk_image_le.trans (hI _))
      (mk_range_le.trans (by simp))
  obtain ⟨δ, rfl⟩ := d.surjective c
  obtain ⟨z, hz, hzw⟩ := hH ((fun i ↦ w (e i)) '' Iic δ) (mk_image_le.trans (hI δ))
  obtain ⟨a, ha⟩ := hcF (range fun n ↦ Nat.pair n (z n))
  obtain ⟨α, rfl⟩ := e.surjective a
  rcases le_total δ α with hδ | hα
  · obtain ⟨n, hn, -⟩ := ha (d δ) (Or.inl ⟨δ, by simpa using hδ, rfl⟩)
    exact hn.false
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (hzw _ ⟨α, hα, rfl⟩)
    obtain ⟨m, hm⟩ := ((finite_Iio N).image (d δ)).bddAbove
    obtain ⟨n, hn, hx⟩ := ha (g (N, m)) (Or.inr ⟨_, rfl⟩)
    by_cases hnN : n < N
    · simp only [g, hnN, ite_true] at hn
      exact (hm ⟨n, hnN, rfl⟩).not_gt hn
    · simp only [g, hnN, ite_false] at hx
      have hmem {k : ℕ} (hk : k < H n) : Nat.pair n k ∈ e α n ↔ k = z n := by
        rw [← hx _ (Nat.pair_lt_pair_right n hk), mem_range]
        exact ⟨fun ⟨j, hj⟩ ↦ by
          obtain ⟨h1, h2⟩ := Nat.pair_eq_pair.mp hj
          exact h2.symm.trans (congrArg z h1), fun hk ↦ ⟨n, by rw [hk]⟩⟩
      have hex : ∃ k < H n, Nat.pair n k ∈ e α n := ⟨z n, hz n, (hmem (hz n)).mpr rfl⟩
      refine hN n (not_lt.mp hnN) ?_
      simp only [w, dite_eq_left hex]
      exact ((hmem hex.choose_spec.1).mp hex.choose_spec.2).symm

open CompactHausdorff.Cohen in
/-- Fewer than `cov(𝒩)` functions have a function below `2 ^ n` which is eventually different from
all of them. -/
theorem exists_eventuallyDifferent_of_lt_nullCoveringNumber {W : Set (ℕ → ℕ)}
    (hW : #W < nullCoveringNumber) :
    ∃ z : ℕ → ℕ, (∀ n, z n < 2 ^ n) ∧ ∀ w ∈ W, ∀ᶠ n in atTop, z n ≠ w n := by
  have hb : ∀ᵐ ω ∂coins, ∀ n, ω n < 2 ^ n := MeasureTheory.ae_all_iff.mpr fun n ↦ by
    have h := coins_apply n (Iio (2 ^ n))ᶜ
    rw [MeasureTheory.ae_iff]
    refine h.trans ?_
    rw [coin, MeasureTheory.Measure.uniformOfFinset_apply]
    simp
  obtain ⟨z, hz⟩ := SetTheory.exists_forall_of_cardinal_lt_nullCoveringNumber coins hW
    (p := fun w ω ↦ (∀ n, ω n < 2 ^ n) ∧ ∀ᶠ n in cofinite, ω n ≠ w.val n)
    fun w ↦ hb.and (ae_eventually_ne w.val)
  by_cases hne : W.Nonempty
  · obtain ⟨w, hw⟩ := hne
    exact ⟨z, (hz ⟨w, hw⟩).1, fun v hv ↦ Nat.cofinite_eq_atTop ▸ (hz ⟨v, hv⟩).2⟩
  · exact ⟨0, fun n ↦ by simp, fun w hw ↦ (hne ⟨w, hw⟩).elim⟩

/-- If `𝔠 = ℵ₂` and `cov(𝒩) > ℵ₁` then the approximation principle fails. -/
theorem not_millerApproximation_of_lt_nullCoveringNumber (hc : 𝔠 = (ℵ_ 2 : Cardinal.{0}))
    (h : ℵ₁ < nullCoveringNumber) : ¬MillerApproximation :=
  not_millerApproximation_of_eventuallyDifferent hc (2 ^ ·) fun _ hW ↦
    exists_eventuallyDifferent_of_lt_nullCoveringNumber (hW.trans_lt h)

end TopologyByExample.SelectionPrinciples
