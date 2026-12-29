/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Theorems.MillerProductPrinciples
import TopologyByExample.Theorems.UniverseProperties.SmallPredictors
import TopologyByExample.Theorems.UniverseProperties.TwoColumnNull
import all TopologyByExample.Theorems.UniverseProperties.TwoColumnNull

/-!
# Failure of the approximation principle

Suppose that `𝔠 = ℵ₂` and that, for some bounds `H n`, every family of `ℵ₁` functions has a
function below `H` which is eventually different from all of them. Then the approximation principle
for Menger products fails. The hypothesis holds if `cov(𝒩) > ℵ₁`, since a random function below
`2 ^ n` is eventually different from any given function.

Use lengths that suffice to read a coded value below `H n`. A family of at most `ℵ₁` sequences
that approximates every real infinitely often at these lengths would contradict the existence
of a function eventually different from the ones coded by the sequences.

This file was written by Claude (Anthropic's AI model) and revised by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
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
  -- The function coded by a sequence of sets.
  let w (a : ℕ → Set ℕ) (n : ℕ) : ℕ :=
    if h : ∃ k < H n, Nat.pair n k ∈ a n then h.choose else 0
  let h (n : ℕ) : ℕ := Nat.pair n (H n)
  obtain ⟨Z, hZ, hp⟩ := hA.exists_small_predictors (ι := Unit) hc
    (by rw [mk_unit]; exact one_lt_aleph0.le.trans aleph0_lt_aleph_one.le)
    (fun _ _ ↦ h)
  obtain ⟨z, hz, hzw⟩ := hH (w '' Z) (mk_image_le.trans hZ)
  obtain ⟨a, ha, hap⟩ := hp (range fun n ↦ Nat.pair n (z n))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hzw _ ⟨a, ha, rfl⟩)
  obtain ⟨n, hn, hx⟩ := hap () N
  have hmem {k : ℕ} (hk : k < H n) : Nat.pair n k ∈ a n ↔ k = z n := by
    rw [← hx _ (Nat.pair_lt_pair_right n hk), mem_range]
    exact ⟨fun ⟨j, hj⟩ ↦ by
      obtain ⟨h1, h2⟩ := Nat.pair_eq_pair.mp hj
      exact h2.symm.trans (congrArg z h1), fun hk ↦ ⟨n, by rw [hk]⟩⟩
  have hex : ∃ k < H n, Nat.pair n k ∈ a n := ⟨z n, hz n, (hmem (hz n)).mpr rfl⟩
  refine hN n hn ?_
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
