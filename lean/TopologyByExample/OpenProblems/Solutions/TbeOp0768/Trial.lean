/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0768.Upper

/-!
# Trial measures for the capacity lower bound

Each ball receives a scaled and translated copy of a probability measure whose
energy is within ten percent of the infimum for the unit ball. Averaging gives
a probability measure on the layer.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0768

open Set Metric MeasureTheory
open scoped ENNReal

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasureSpace E] [BorelSpace E]

/-- Each ball has a unit mass with controlled energy. -/
structure Trial {n : ℕ} (p : Cell n → E) where
  /-- The measures indexed by the grid. -/
  μ : Cell n → Measure E
  supported (i : Cell n) : μ i (tile p i)ᶜ = 0
  mass (i : Cell n) : μ i univ = 1
  bound (i : Cell n) : energy (μ i) (μ i) ≤ ENNReal.ofReal (1.1 * (cost E) / rad n)

theorem exists_trial (hfinE : baseEnergy E < ∞) {n : ℕ} (p : Cell n → E) : Nonempty (Trial p) := by
  have hh : baseEnergy E < ENNReal.ofReal (1.1 * (cost E)) := by
    have : (cost E) < 1.1 * (cost E) := by linarith [(cost_pos hfinE)]
    have h := (ENNReal.ofReal_lt_ofReal_iff (lt_trans (cost_pos hfinE) this)).mpr this
    rw [cost, ENNReal.ofReal_toReal hfinE.ne] at h
    exact h
  obtain ⟨ρ, hρ, he⟩ := exists_near (E := E) _ hh
  have : IsProbabilityMeasure ρ := ⟨hρ.2⟩
  let f : Cell n → E → E := fun i x => p i + rad n • x
  have hf (i : Cell n) : Measurable (f i) := by unfold f; fun_prop
  refine ⟨⟨fun i => ρ.map (f i), fun i => ?_, fun i => ?_, fun i => ?_⟩⟩
  · rw [tile, Measure.map_apply (hf i) isClosed_closedBall.measurableSet.compl]
    refine measure_mono_null ?_ hρ.1
    intro x hx h
    apply hx
    change dist (p i + rad n • x) (p i) ≤ rad n
    rw [dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs, abs_of_pos (rad_pos n)]
    have hb := mem_closedBall.mp h
    rw [dist_zero_right] at hb
    exact mul_le_of_le_one_right (rad_pos n).le hb
  · rw [Measure.map_apply (hf i) MeasurableSet.univ, preimage_univ, hρ.2]
  · unfold f
    rw [energy_scale ρ ρ (p i) (rad_pos n), ENNReal.ofReal_div_of_pos (rad_pos n),
      div_eq_mul_inv, mul_comm]
    gcongr

variable {n m : ℕ} {p : Cell n → E} {q : Cell m → E}

instance isProbabilityPiece (t : Trial p) (i : Cell n) : IsProbabilityMeasure (t.μ i) := ⟨t.mass i⟩

/-- Number of balls, represented as a real for estimates. -/
def count (n : ℕ) : ℝ := (size n : ℝ) ^ 2

theorem count_pos (n : ℕ) : 0 < count n := by have := size_pos n; unfold count; positivity

theorem card_count (n : ℕ) :
    ((Finset.univ : Finset (Cell n)).card : ℝ≥0∞) = ENNReal.ofReal (count n) := by
  simp [count, Cell, pow_two, ENNReal.ofReal_mul]

/-- Uniform mixture over a whole layer. -/
def Trial.mix (t : Trial p) : Measure E :=
  ENNReal.ofReal (count n)⁻¹ • ∑ i, t.μ i

omit [NormedSpace ℝ E] [FiniteDimensional ℝ E] [BorelSpace E] in
theorem Trial.mass_mix (t : Trial p) : t.mix univ = 1 := by
  simp only [Trial.mix, smul_apply, sum_apply, Trial.mass, Finset.sum_const,
    nsmul_eq_mul, mul_one, smul_eq_mul, card_count]
  rw [← ENNReal.ofReal_mul (inv_pos.mpr (count_pos n)).le,
    inv_mul_cancel₀ (count_pos n).ne', ENNReal.ofReal_one]

instance isProbabilityMix (t : Trial p) : IsProbabilityMeasure t.mix := ⟨t.mass_mix⟩

omit [NormedSpace ℝ E] [FiniteDimensional ℝ E] [BorelSpace E] in
theorem Trial.support_mix (t : Trial p) : t.mix (layer p)ᶜ = 0 := by
  have h (i : Cell n) : t.μ i (layer p)ᶜ = 0 :=
    measure_mono_null (compl_subset_compl.mpr (subset_iUnion (tile p) i)) (t.supported i)
  simp [Trial.mix, h]

theorem energy_comm (μ ν : Measure E) [SFinite μ] [SFinite ν] : energy μ ν = energy ν μ := by
  rw [energy, lintegral_lintegral_swap
    (show AEMeasurable (Function.uncurry fun x y : E => (edist x y)⁻¹) (μ.prod ν)
      from (measurable_fst.edist measurable_snd).inv.aemeasurable)]
  exact lintegral_congr fun y => lintegral_congr fun x => by rw [edist_comm]

omit [NormedSpace ℝ E] [FiniteDimensional ℝ E] [BorelSpace E] in
theorem Trial.energy_le (t : Trial p) (u : Trial q) {i : Cell n} {j : Cell m} {b : ℝ}
    (hb : ∀ x ∈ tile p i, ∀ y ∈ tile q j, (edist x y)⁻¹ ≤ ENNReal.ofReal b) :
    energy (t.μ i) (u.μ j) ≤ ENNReal.ofReal b := by
  have hx : ∀ᵐ x ∂t.μ i, x ∈ tile p i := ae_iff.mpr (t.supported i)
  have hy : ∀ᵐ y ∂u.μ j, y ∈ tile q j := ae_iff.mpr (u.supported j)
  calc
    _ ≤ ∫⁻ _x, ∫⁻ _y, ENNReal.ofReal b ∂u.μ j ∂t.μ i :=
      lintegral_mono_ae (hx.mono fun x h => lintegral_mono_ae (hy.mono (hb x h)))
    _ = _ := by simp

theorem Trial.energy_sum (t : Trial p) (u : Trial q) :
    energy t.mix u.mix = ENNReal.ofReal (count n)⁻¹ * ENNReal.ofReal (count m)⁻¹ *
      ∑ j, ∑ i, energy (t.μ i) (u.μ j) := by
  unfold Trial.mix
  rw [energy_smul, energy_comm]
  congr 1
  rw [energy, lintegral_finsetSum_measure]
  refine Finset.sum_congr rfl fun j _ => ?_
  change energy (u.μ j) (∑ i, t.μ i) = _
  rw [energy_comm, energy, lintegral_finsetSum_measure]
  rfl

theorem Trial.mix_bound (t : Trial p) (u : Trial q) {v : ℝ}
    (h : ∀ j, ∑ i, energy (t.μ i) (u.μ j) ≤ ENNReal.ofReal (count n * v)) :
    energy t.mix u.mix ≤ ENNReal.ofReal v := by
  have hn := count_pos n
  have hm := count_pos m
  rw [Trial.energy_sum]
  refine le_trans (mul_le_mul_right (Finset.sum_le_card_nsmul _ _ _ fun j _ => h j) _) ?_
  rw [nsmul_eq_mul, card_count,
    ← ENNReal.ofReal_mul (inv_pos.mpr hn).le, ← ENNReal.ofReal_mul hm.le,
    ← ENNReal.ofReal_mul (by positivity)]
  exact le_of_eq (congrArg ENNReal.ofReal (by field_simp))

end TopologyByExample.OpenProblems.Solutions.TbeOp0768
