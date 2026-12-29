/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
import TopologyByExample.Forcing.MillerModels.NullHitting
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.MengerAlphaRules
import TopologyByExample.Operators.DyadicStepFunctions
import TopologyByExample.Theorems.UniverseProperties.TwoColumnNull

/-!
# The null ideal, products of Menger spaces and the properties `α₁` and `α₂`

A random set of numbers splits any given infinite set almost surely. So it splits fewer than
`cov(𝒩)` infinite sets at once, and `cov(𝒩) ≤ 𝔯`. If `cov(𝒩) = 𝔠` then `𝔡 ≤ 𝔯`, so there are two
Menger sets of reals whose product is not Menger. This is the rule `NE => ~Mp`, for the lists in
`notes/forcing/universe-principles.yaml`.

If `𝔟 ≤ cov(𝒩)` and `non(𝒩) ≤ 𝔡` then some countable space is `α₂` and not `α₁`. So `cov(𝒩) = 𝔠`
and `non(𝒩) = ℵ₁` together refute `Al`, for each value of `𝔠`. This is the rule `NE, NU => ~Al`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set MeasureTheory
open TopologyByExample.SetTheory TopologyByExample.DyadicSteps

namespace TopologyByExample

namespace CardinalCharacteristics

/-- A random sequence is almost surely not constant on the end of an infinite set. -/
private theorem coins_constant {y : Set ℕ} (hy : y.Infinite) (i : Bool) (N : ℕ) :
    coins {x : ℕ → Bool | ∀ n ∈ y, N ≤ n → x n = i} = 0 := by
  have hinf : (y \ Iio N).Infinite := hy.sdiff (finite_Iio N)
  refine le_antisymm (ge_of_tendsto' (ENNReal.tendsto_pow_atTop_nhds_zero_of_lt_one
    (r := (2 : ENNReal)⁻¹) (by simp)) fun k ↦ ?_) zero_le
  obtain ⟨t, ht, hk⟩ := hinf.exists_subset_card_eq k
  calc coins {x : ℕ → Bool | ∀ n ∈ y, N ≤ n → x n = i}
      ≤ coins (Set.pi (t : Set ℕ) fun _ ↦ {i}) := measure_mono fun x hx n hn ↦
        hx n (ht hn).1 (not_lt.mp (ht hn).2)
    _ = 2⁻¹ ^ k := by
      rw [coins, Measure.infinitePi_pi _ fun _ _ ↦ .of_discrete]
      simp [coin_singleton, hk]

/-- A random set of numbers almost surely splits a given infinite set. -/
private theorem ae_splits {y : Set ℕ} (hy : y.Infinite) :
    ∀ᵐ x : ℕ → Bool ∂coins, Splits ({n | x n = true}) y := by
  have h : ∀ᵐ x : ℕ → Bool ∂coins, ∀ (i : Bool) (N : ℕ), ¬∀ n ∈ y, N ≤ n → x n = i :=
    ae_all_iff.mpr fun i ↦ ae_all_iff.mpr fun N ↦ by
      rw [ae_iff]
      simpa using coins_constant hy i N
  filter_upwards [h] with x hx
  have key (i : Bool) {s : Set ℕ} (hs : ∀ n ∈ y, n ∉ s → x n = i) : s.Infinite := fun hf ↦ by
    obtain ⟨N, hN⟩ := hf.bddAbove
    exact hx i (N + 1) fun n hn hle ↦ hs n hn fun h ↦ (hN h).not_gt hle
  exact ⟨key false fun n hn h ↦ by simpa [hn] using h,
    key true fun n hn h ↦ by simpa [hn] using h⟩

/-- The covering number of the null ideal is at most the reaping number. -/
theorem nullCoveringNumber_le_reapingNumber : nullCoveringNumber ≤ reapingNumber := by
  obtain ⟨R, hR, hc⟩ := reapingNumber_exists_witness
  by_contra! hlt
  obtain ⟨x, hx⟩ := SetTheory.exists_forall_of_cardinal_lt_nullCoveringNumber coins (hc ▸ hlt)
    (p := fun y : R ↦ fun x ↦ Splits ({n | x n = true}) y) fun y ↦ ae_splits (hR.1 y y.property)
  have hs (y : Set ℕ) (hy : y ∈ R) : Splits ({n | x n = true}) y := hx ⟨y, hy⟩
  rcases R.eq_empty_or_nonempty with rfl | ⟨y, hy⟩
  · exact hR.2 ⟨univ, infinite_univ, by simp⟩
  · exact hR.2 ⟨{n | x n = true}, (hs y hy).1.mono inter_subset_right, hs⟩

end CardinalCharacteristics

namespace UniversePrinciple

open CardinalCharacteristics UniverseProperty

/-- Rule `NE => ~Mp`. -/
theorem NE_imp_not_Mp (h : NE) : ¬Mp :=
  dominatingNumber_le_reapingNumber_imp_not_Mp
    ((dominatingNumber_le_continuum.trans h.ge).trans nullCoveringNumber_le_reapingNumber)

/-- Rule `NE, NU => ~Al`. -/
theorem NE_and_NU_imp_not_Al (h : NE) (hn : NU) : ¬Al := fun hAl ↦ by
  obtain ⟨X, _, -, h2, h1⟩ := Alpha.exists_two_not_one_of_boundingNumber_le_nullCoveringNumber
    (boundingNumber_le_continuum.trans h.ge) (hn.trans_le aleph_one_le_dominatingNumber)
  exact h1 (hAl X h2)

assert_standard_axioms NE_imp_not_Mp
assert_standard_axioms NE_and_NU_imp_not_Al

end UniversePrinciple

end TopologyByExample
