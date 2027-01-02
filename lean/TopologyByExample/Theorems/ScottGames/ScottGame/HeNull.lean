/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.HeRank
public import TopologyByExample.Forcing.MillerModels.NullHitting
import all TopologyByExample.Forcing.MillerModels.NullHitting
import all TopologyByExample.Theorems.UniverseProperties.TwoColumnNull

/-!
# The additivity in the He construction is bounded by both uniformities

Work with the product of uniform measures from TwoColumnNull. At even
coordinates the probability of being in a given narrow mask is summable.
So a set of size non(𝒩) already suffices to escape the small ideal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter MeasureTheory ProbabilityTheory
open Cardinal hiding univ
open scoped ENNReal

namespace TopologyByExample.ScottGame

open He CardinalCharacteristics CompactHausdorff.Cohen

private def randomWord (x : ℕ → ℕ) := residue fun n ↦ x (n + 1)

private theorem uniform (k : ℕ) (a : Letter k) :
    coins {x | randomWord x k = a} = (2 ^ (k + 1) : ℝ≥0∞)⁻¹ := by
  have he : {x | randomWord x k = a} = {x : ℕ → ℕ | x (k + 1) ≡ a.val [MOD 2 ^ (k + 1)]} := by
    ext x
    simp [randomWord, residue, Fin.ext_iff, Nat.ModEq, Nat.mod_eq_of_lt a.isLt]
  rw [he, Alpha.coins_modEq le_rfl]

private theorem hits (n : ℕ) (F : Finset (Letter (2 * n))) (hf : F.card ≤ 2 ^ n) :
    coins {x | randomWord x (2 * n) ∈ F} ≤ (2 ^ n : ℝ≥0∞)⁻¹ := by
  calc
    _ ≤ coins (⋃ a ∈ F, {x | randomWord x (2 * n) = a}) :=
      measure_mono fun x hx ↦ mem_iUnion₂.mpr ⟨_, hx, rfl⟩
    _ ≤ ∑ a ∈ F, coins {x | randomWord x (2 * n) = a} := measure_biUnion_finset_le _ _
    _ = F.card * (2 ^ (2 * n + 1) : ℝ≥0∞)⁻¹ := by simp [uniform]
    _ ≤ (2 ^ n : ℝ≥0∞) * (2 ^ (n + n) : ℝ≥0∞)⁻¹ := by
      apply mul_le_mul' _ (ENNReal.inv_le_inv.mpr (pow_le_pow_right₀ (by simp) (by omega)))
      exact_mod_cast hf
    _ = _ := by
      rw [pow_add, ENNReal.mul_inv (by simp) (by simp), ← mul_assoc,
        ENNReal.mul_inv_cancel (by simp) (by simp), one_mul]

private theorem misses (M : Mask) (hm : ∀ k, (M k).card ≤ 2 ^ (k / 2)) :
    ∀ᵐ x ∂coins, ¬Catches M (randomWord x) := by
  let A (n : ℕ) := {x | randomWord x (2 * n) ∈ M (2 * n)}
  have h : ∑' n, (2 ^ n : ℝ≥0∞)⁻¹ ≠ ∞ := by
    simp_rw [ENNReal.inv_pow, ENNReal.tsum_geometric, ENNReal.one_sub_inv_two, inv_inv]
    exact ENNReal.ofNat_ne_top
  have hf : ∑' n, coins (A n) ≠ ∞ :=
    ne_top_of_le_ne_top h (tsum_le_tsum fun n ↦ hits n _ (by simpa using hm (2 * n)))
  filter_upwards [ae_finite_setOfPred_mem hf] with x hx
  intro hc
  obtain ⟨K, hk⟩ := eventually_atTop.mp hc
  obtain ⟨N, hn⟩ := hx.bddAbove
  let j := K + N + 1
  exact (show N < j by unfold j; omega).not_ge (hn (show x ∈ A j from
    hk _ (by unfold j; omega)))

theorem kappa_le_nonnull : He.κ ≤ nullUniformityNumber := by
  obtain ⟨S, hs, h⟩ := SetTheory.exists_card_le_nullUniformityNumber coins
  refine le_trans (kappa_le (S := randomWord '' S) ?_) (mk_image_le.trans hs)
  intro hsmall
  obtain ⟨M, hm, hc⟩ := hsmall 1
  obtain ⟨x, hx, hy⟩ := h (fun x ↦ ∀ j, ¬Catches (M j) (randomWord x))
    (ae_all_iff.mpr fun j ↦ misses (M j) (hm j))
  obtain ⟨j, hj⟩ := hc _ (mem_image_of_mem _ hx)
  exact hy j hj

theorem not_sober_of_nonnull (h : nullUniformityNumber = ℵ₁) : ¬Sobriety :=
  not_sober_of_he (le_antisymm (kappa_le_nonnull.trans h.le)
    (aleph_one_le_iff.mpr He.uncountable_κ))

/-- Necessary cardinal inequalities for any model satisfying
the universal W-space assertions. -/
theorem cardinal_bounds (h : Sobriety) :
    ℵ₁ < He.κ ∧ He.κ ≤ min meagreUniformityNumber nullUniformityNumber :=
  ⟨lt_of_le_of_ne (aleph_one_le_iff.mpr He.uncountable_κ)
    (fun he ↦ not_sober_of_he he.symm h), le_min kappa_le_nonmeagre kappa_le_nonnull⟩

end TopologyByExample.ScottGame
