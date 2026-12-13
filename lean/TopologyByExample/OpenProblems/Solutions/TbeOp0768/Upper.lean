/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0768.Parameters
import Mathlib.Algebra.Order.Chebyshev

/-!
# Bounding the capacity of a grid of small balls

Splitting a measure according to disjoint open balls discards only nonnegative terms
of its energy. On each ball the energy of the rescaled probability measure is at least
the infimum for the unit ball. Cauchy–Schwarz then bounds the total mass.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0768

open Set Metric MeasureTheory
open scoped ENNReal

variable {E : Type} [NormedAddCommGroup E] [MeasureSpace E]

/-- The reference energy as a real number. -/
def cost (E : Type) [NormedAddCommGroup E] [MeasureSpace E] := (baseEnergy E).toReal

theorem cost_lower (hfinE : baseEnergy E < ∞) : 1 / 2 ≤ cost E := by
  have h := ENNReal.toReal_mono hfinE.ne (baseEnergy_lower E)
  norm_num [cost] at h ⊢
  linarith

theorem cost_pos (hfinE : baseEnergy E < ∞) : 0 < cost E := by linarith [cost_lower hfinE]

/-- Mass scale of the example. -/
def unitMass (E : Type) [NormedAddCommGroup E] [MeasureSpace E] := Real.sqrt (budget / cost E)

theorem unitMass_pos (hfinE : baseEnergy E < ∞) : 0 < unitMass E :=
  Real.sqrt_pos.mpr (div_pos budget_pos (cost_pos hfinE))

theorem unitMass_sq (hfinE : baseEnergy E < ∞) : unitMass E ^ 2 * cost E = budget := by
  rw [unitMass, Real.sq_sqrt (div_pos budget_pos (cost_pos hfinE)).le,
    div_mul_cancel₀ _ (cost_pos hfinE).ne']

variable [NormedSpace ℝ E] [FiniteDimensional ℝ E] [BorelSpace E]

private theorem local_bound (μ : Measure E) (p : E) {r : ℝ} (hr : 0 < r)
    (hs : μ (ball p r)ᶜ = 0) (he : energy μ μ ≠ ∞) :
    μ univ ≠ ∞ ∧ (μ univ).toReal ^ 2 * (cost E) ≤ r * (energy μ μ).toReal := by
  have ht : μ univ ≠ ∞ := by
    have h : ∀ᵐ x ∂μ, x ∈ ball p r := ae_iff.mpr hs
    have hi : (ENNReal.ofReal (2 * r))⁻¹ * μ univ * μ univ ≤ energy μ μ := by
      calc
        _ = ∫⁻ _x, ∫⁻ _y, (ENNReal.ofReal (2 * r))⁻¹ ∂μ ∂μ := by simp
        _ ≤ energy μ μ := by
          refine lintegral_mono_ae (h.mono fun x hx => lintegral_mono_ae (h.mono fun y hy => ?_))
          apply ENNReal.inv_le_inv.mpr
          rw [edist_dist]
          exact ENNReal.ofReal_le_ofReal ((dist_triangle_right x y p).trans
            (by linarith [mem_ball.mp hx, mem_ball.mp hy]))
    intro ht
    rw [ht, ENNReal.mul_top (ENNReal.inv_ne_zero.mpr ENNReal.ofReal_ne_top),
      ENNReal.top_mul ENNReal.top_ne_zero] at hi
    exact he (top_unique hi)
  have : IsFiniteMeasure μ := ⟨lt_top_iff_ne_top.mpr ht⟩
  let f : E → E := fun x => -(r⁻¹ • p) + r⁻¹ • x
  have hf : Measurable f := by unfold f; fun_prop
  have hm : μ.map f bodyᶜ = 0 := by
    rw [body, Measure.map_apply hf isClosed_closedBall.measurableSet.compl]
    refine measure_mono_null ?_ hs
    intro x hx h
    apply hx
    change dist (f x) 0 ≤ 1
    rw [dist_zero_right, show f x = r⁻¹ • (x - p) by simp [f, sub_eq_neg_add],
      norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hr), ← dist_eq_norm,
      inv_mul_le_iff₀ hr, mul_one]
    exact (mem_ball.mp h).le
  have hb := body_lower _ hm
  rw [Measure.map_apply hf MeasurableSet.univ, preimage_univ,
    show energy (μ.map f) (μ.map f) = _ from energy_scale μ μ (-(r⁻¹ • p)) (inv_pos.mpr hr),
    ENNReal.ofReal_inv_of_pos hr, inv_inv] at hb
  have hh := ENNReal.toReal_mono (ENNReal.mul_ne_top ENNReal.ofReal_ne_top he) hb
  simpa only [pow_two, cost, ENNReal.toReal_mul, ENNReal.toReal_ofReal hr.le] using And.intro ht hh

private theorem split_bound (hfinE : baseEnergy E < ∞) {n : ℕ} (p : Cell n → E)
    (hd : Pairwise (Function.onFun Disjoint (enlarged p)))
    (μ : Measure E) (hs : μ (⋃ i, enlarged p i)ᶜ = 0) (he : energy μ μ ≤ 1) :
    μ univ ≤ ENNReal.ofReal (1.05 * (unitMass E)) := by
  let ν := fun i => μ.restrict (enlarged p i)
  have hm : ∀ i, MeasurableSet (enlarged p i) := fun _ => measurableSet_ball
  have hμ : μ.restrict (⋃ i, enlarged p i) = μ :=
    Measure.restrict_eq_self_of_ae_mem (ae_iff.mpr hs)
  have htotal : μ univ = ∑ i, ν i univ := by
    have hh := congrArg (fun η : Measure E => η univ) hμ
    simpa only [ν, Measure.restrict_apply_univ, measure_iUnion hd hm, tsum_fintype] using hh.symm
  have hsum : ∑ i, energy (ν i) (ν i) ≤ 1 := by
    refine le_trans (b := ∑ i, energy (ν i) μ) (Finset.sum_le_sum fun i _ =>
      lintegral_mono fun _ => lintegral_mono' Measure.restrict_le_self le_rfl) ?_
    have hi := lintegral_iUnion (μ := μ) hm hd (fun x => ∫⁻ y, (edist x y)⁻¹ ∂μ)
    rw [tsum_fintype, hμ] at hi
    simp only [energy, ν]
    rw [← hi]
    exact he
  have hfin : ∀ i, energy (ν i) (ν i) ≠ ∞ :=
    fun i => ENNReal.sum_ne_top.mp (ne_top_of_le_ne_top ENNReal.one_ne_top hsum) i
      (Finset.mem_univ i)
  have hi (i : Cell n) := local_bound (ν i) (p i)
    (show 0 < 1.01 * rad n by have := rad_pos n; positivity)
    (ae_iff.mp (ae_restrict_mem (hm i))) (hfin i)
  have hu := (unitMass_pos hfinE)
  rw [htotal, ENNReal.le_ofReal_iff_toReal_le
    (ENNReal.sum_ne_top.mpr fun i _ => (hi i).1) (by positivity),
    ENNReal.toReal_sum fun i _ => (hi i).1]
  have hreal := ENNReal.toReal_mono ENNReal.one_ne_top hsum
  rw [ENNReal.toReal_sum fun i _ => hfin i, ENNReal.toReal_one] at hreal
  have hsize : 0 < (size n : ℝ) := by exact_mod_cast size_pos n
  have hsq : (∑ i, (ν i univ).toReal) ^ 2 * (cost E) ≤ 1.01 * budget := by
    calc
      _ ≤ (Finset.univ : Finset (Cell n)).card *
          (∑ i, (ν i univ).toReal ^ 2) * (cost E) :=
        mul_le_mul_of_nonneg_right sq_sum_le_card_mul_sum_sq (cost_pos hfinE).le
      _ = (size n : ℝ) ^ 2 * (∑ i, (ν i univ).toReal ^ 2 * (cost E)) := by
        rw [mul_assoc, Finset.sum_mul]
        simp [Cell, pow_two]
      _ ≤ (size n : ℝ) ^ 2 * ∑ i, 1.01 * rad n * (energy (ν i) (ν i)).toReal :=
        mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun i _ => (hi i).2) (sq_nonneg _)
      _ ≤ (size n : ℝ) ^ 2 * (1.01 * rad n * 1) := by
        rw [← Finset.mul_sum]
        have := rad_pos n
        gcongr
      _ = _ := by unfold rad; field_simp
  have h := (mul_le_mul_iff_left₀ (cost_pos hfinE)).mp
    (show (∑ i, (ν i univ).toReal) ^ 2 * (cost E) ≤ (1.05 * (unitMass E)) ^ 2 * (cost E) by
      nlinarith [(unitMass_sq hfinE), budget_pos])
  nlinarith

/-- The union of the closed balls at one level. -/
def layer {n : ℕ} (p : Cell n → E) : Set E := ⋃ i, tile p i

omit [BorelSpace E] [MeasureSpace E] in
theorem layer_compact {n : ℕ} (p : Cell n → E) : IsCompact (layer p) :=
  isCompact_iUnion (fun _ => isCompact_closedBall _ _)

theorem capacity_upper (hfinE : baseEnergy E < ∞) {n : ℕ} (p : Cell n → E)
    (hd : Pairwise (Function.onFun Disjoint (enlarged p))) :
    outerCapacity (layer p) ≤ ENNReal.ofReal (1.05 * (unitMass E)) := by
  have ho : IsOpen (⋃ i, enlarged p i) := isOpen_iUnion fun _ => isOpen_ball
  have hsub : layer p ⊆ ⋃ i, enlarged p i :=
    iUnion_mono fun _ => closedBall_subset_ball (by linarith [rad_pos n])
  refine iInf_le_of_le (⋃ i, enlarged p i) (iInf_le_of_le ho (iInf_le_of_le hsub ?_))
  refine iSup_le fun K => iSup_le fun _ => iSup_le fun hK => iSup_le fun μ =>
    iSup_le fun hμ => iSup_le fun he => ?_
  exact split_bound hfinE p hd μ (measure_mono_null (compl_subset_compl.mpr hK) hμ) he

end TopologyByExample.OpenProblems.Solutions.TbeOp0768
