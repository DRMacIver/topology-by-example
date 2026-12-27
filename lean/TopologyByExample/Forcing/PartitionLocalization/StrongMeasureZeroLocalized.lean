/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiModels.Guess
public import TopologyByExample.Forcing.Universe.OpenCells
public import TopologyByExample.Theorems.BoundedLocalization.OneBound
import Mathlib.Probability.Distributions.Uniform
import Mathlib.Probability.ProductMeasure
import TopologyByExample.Theorems.UniverseProperties.TwoColumnNull

/-!
# Localisation below one bound, the null ideal and strong measure zero sets

A random function below a fast bound is almost surely not captured by a given slalom of small width.
So localisation below one bound implies `cov(𝒩) = ℵ₁`. In particular it fails when
`cov(𝒩) = 𝔠 > ℵ₁`.

Suppose also that `𝔟 > ℵ₁`. If `X` has strong measure zero, then for each sequence of functions on
the Cantor space, the `n`-th of which depends on finitely many bits and is below the bound at `n`,
one of the `ℵ₁` slaloms captures the values at each point of `X`, for all but finitely many `n`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set MeasureTheory PiNat
open TopologyByExample.CardinalCharacteristics TopologyByExample.OpenCells

namespace TopologyByExample

/-- The uniform probability measure on the numbers up to `b n`. -/
private noncomputable def below (b : ℕ → ℕ) (n : ℕ) : Measure ℕ :=
  Measure.uniformOfFinset (Finset.range (b n + 1))

private instance (b : ℕ → ℕ) (n : ℕ) : IsProbabilityMeasure (below b n) := ⟨by
  rw [below, Measure.uniformOfFinset_apply]
  simp only [mem_univ, Finset.filter_true, Finset.card_range]
  exact ENNReal.div_self (by simp) (ENNReal.natCast_ne_top _)⟩

private theorem below_le (b : ℕ → ℕ) (n : ℕ) (s : Finset ℕ) :
    below b n s ≤ s.card * ((b n + 1 : ℕ) : ENNReal)⁻¹ := by
  rw [← biUnion_of_singleton (s : Set ℕ)]
  refine (measure_biUnion_finset_le s _).trans ?_
  rw [← nsmul_eq_mul]
  refine Finset.sum_le_card_nsmul _ _ _ fun a _ ↦ ?_
  rw [below, Measure.uniformOfFinset_apply_singleton]
  split_ifs <;> simp

/-- A random function is almost surely not captured by a slalom which has at most half of the
numbers up to `b n`, for almost all `n`. -/
private theorem ae_escapes {b : ℕ → ℕ} {S : ℕ → Finset ℕ}
    (hS : ∀ᶠ n in atTop, 2 * (S n).card ≤ b n) :
    ∀ᵐ h ∂Measure.infinitePi (below b), (∀ n, h n ≤ b n) ∧ ¬∀ n, h n ∈ S n := by
  refine .and (ae_all_iff.mpr fun n ↦ ?_) ?_
  · have h0 : ∀ᵐ k ∂below b n, k ≤ b n := by
      refine measure_mono_null (t := ⋃ k ∈ {k | b n < k}, {k}) (fun k hk ↦ ?_) ?_
      · simpa using hk
      · refine (measure_biUnion_null_iff (to_countable _)).mpr fun k hk ↦ ?_
        rw [below, Measure.uniformOfFinset_apply_singleton, ite_eq_right]
        simpa using hk
    exact (measurePreserving_eval_infinitePi (below b) n).quasiMeasurePreserving.ae h0
  · obtain ⟨N, hN⟩ := eventually_atTop.mp hS
    rw [ae_iff]
    refine le_antisymm (ge_of_tendsto' (ENNReal.tendsto_pow_atTop_nhds_zero_of_lt_one
      (r := (2 : ENNReal)⁻¹) (by simp)) fun k ↦ ?_) zero_le
    calc Measure.infinitePi (below b) {h | ¬¬∀ n, h n ∈ S n}
        ≤ Measure.infinitePi (below b)
            (Set.pi (Finset.Ico N (N + k) : Set ℕ) fun n ↦ (S n : Set ℕ)) :=
          measure_mono fun h hh n _ ↦ (not_not.mp hh) n
      _ = ∏ n ∈ Finset.Ico N (N + k), below b n (S n) :=
          Measure.infinitePi_pi _ fun _ _ ↦ .of_discrete
      _ ≤ ∏ _n ∈ Finset.Ico N (N + k), (2 : ENNReal)⁻¹ := Finset.prod_le_prod fun n hn ↦ by
          refine (below_le b n _).trans ?_
          rw [← div_eq_mul_inv]
          refine ENNReal.div_le_of_le_mul ?_
          rw [mul_comm, ← div_eq_mul_inv,
            ENNReal.le_div_iff_mul_le (.inl two_ne_zero) (.inl (by simp))]
          have h := hN n (Finset.mem_Ico.mp hn).1
          exact_mod_cast (by omega : (S n).card * 2 ≤ b n + 1)
      _ = 2⁻¹ ^ k := by simp

/-- Localisation below one bound implies `cov(𝒩) = ℵ₁`. -/
theorem SetTheory.OneBoundLocalization.nullCoveringNumber_eq
    (h : SetTheory.OneBoundLocalization) : nullCoveringNumber = ℵ₁ := by
  obtain ⟨w, b, hb, S, hS, hcatch⟩ := h
  refine le_antisymm (not_lt.mp fun hlt ↦ ?_) aleph_one_le_nullCoveringNumber
  have hwb : ∀ᶠ n in atTop, 2 * w n ≤ b n := by
    filter_upwards [hb 1, hb 2] with n h1 h2
    rcases Nat.eq_zero_or_pos (w n) with h0 | h0
    · simp [h0]
    have h3 : 2 * w n < 2 ^ (2 * w n) := Nat.lt_two_pow_self
    exact h3.le.trans (Nat.lt_two_pow_self.le.trans h2)
  obtain ⟨g, hg⟩ := SetTheory.exists_forall_of_cardinal_lt_nullCoveringNumber
    (Measure.infinitePi (below b)) (J := OmegaOne) (by rwa [NeighbourhoodSystem.mk_omegaOne])
    fun ξ ↦ ae_escapes (hwb.mono fun n hn ↦ (Nat.mul_le_mul_left 2 (hS ξ n)).trans hn)
  have : Nonempty OmegaOne :=
    mk_ne_zero_iff.mp (NeighbourhoodSystem.mk_omegaOne ▸ (aleph_pos 1).ne')
  obtain ⟨ξ, hξ⟩ := hcatch g (hg (Classical.arbitrary _)).1
  exact (hg ξ).2 hξ

/-- Localisation below one bound and `cov(𝒩) = 𝔠` imply the continuum hypothesis. -/
theorem SetTheory.OneBoundLocalization.continuum_eq (h : SetTheory.OneBoundLocalization)
    (hN : nullCoveringNumber = 𝔠) : (𝔠 : Cardinal.{0}) = ℵ₁ :=
  hN.symm.trans h.nullCoveringNumber_eq

/-- **Strong measure zero sets are localised.** Suppose that `𝔟 > ℵ₁` and that localisation below
one bound holds, with bound `b` and slaloms `S ξ` for `ξ < ω₁`. Let `X` have strong measure zero and
let `f n` be a function on the Cantor space which depends on finitely many bits and is at most
`b n`. Then for some `ξ`, at each point `x` of `X`, almost all values `f n x` are in `S ξ n`. -/
theorem OpenCells.IsStrongMeasureZero.exists_localizes {X : Set (ℕ → Bool)}
    (hX : IsStrongMeasureZero X) (hb : ℵ₁ < boundingNumber) {b : ℕ → ℕ}
    {S : OmegaOne → ℕ → Finset ℕ} (hS : ∀ h : ℕ → ℕ, (∀ n, h n ≤ b n) → ∃ ξ, ∀ n, h n ∈ S ξ n)
    (f : ℕ → (ℕ → Bool) → ℕ) (g : ℕ → ℕ) (hg : ∀ n x y, y ∈ cylinder x (g n) → f n x = f n y)
    (hf : ∀ n x, f n x ≤ b n) :
    ∃ ξ, ∀ x ∈ X, ∀ᶠ n in atTop, f n x ∈ S ξ n := by
  by_contra! hne
  obtain ⟨p, c, hp, hc⟩ := exists_diagonal_guess hX (by rwa [NeighbourhoodSystem.mk_omegaOne])
    (fun ξ n ↦ {x | f n x ∉ S ξ n}) g
    (fun ξ n x y hy hx ↦ by rwa [mem_ofPred_eq, ← hg n x y hy]) hne
  -- In the `j`-th interval take the values at the `j`-th guess.
  have hidx (n : ℕ) : ∃ j, n ∈ Ico (p j) (p (j + 1)) ∨ ∀ i, n ∉ Ico (p i) (p (i + 1)) := by
    by_cases h : ∃ i, n ∈ Ico (p i) (p (i + 1))
    · exact h.imp fun _ ↦ .inl
    · exact ⟨0, .inr (not_exists.mp h)⟩
  choose j hj using hidx
  obtain ⟨ξ, hξ⟩ := hS (fun n ↦ f n (c (j n))) fun n ↦ hf n _
  obtain ⟨i, n, hn, hni⟩ := (hc ξ).exists
  have hji : j n = i := by
    have h := (hj n).resolve_right fun h ↦ h i hn
    refine le_antisymm (Nat.lt_succ_iff.mp ?_) (Nat.lt_succ_iff.mp ?_)
    · exact hp.lt_iff_lt.mp (h.1.trans_lt hn.2)
    · exact hp.lt_iff_lt.mp (hn.1.trans_lt h.2)
  exact hni (hji ▸ hξ n)

end TopologyByExample
