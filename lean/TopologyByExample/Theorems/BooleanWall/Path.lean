/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanWall.Interval
public import Mathlib.Topology.Path
public import Mathlib.MeasureTheory.Integral.Lebesgue.DominatedConvergence

/-!
# Switching along an interval in L¹

Use the moving cutoff path from the van Mill construction. Pointwise
the path follows one of its endpoint values almost everywhere, so it
lies in the metric interval between the endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.BooleanWall

open MeasureTheory
open scoped ENNReal

namespace Algebra

variable {E : Type} [NormedAddCommGroup E]

private def cut (f : Lp E 1 μ) (t : ℝ) : Lp E 1 μ :=
  ((Lp.memLp f).indicator (measurableSet_Iic (a := t)).nullMeasurableSet).toLp _

private theorem continuous_cut (f : Lp E 1 μ) : Continuous (cut f) := by
  let g := fun t : ℝ ↦ (Iic t).indicator (⇑f)
  have hg : ∀ t, MemLp (g t) 1 μ :=
    fun _ ↦ (Lp.memLp f).indicator measurableSet_Iic.nullMeasurableSet
  refine continuous_iff_continuousAt.mpr fun t ↦ ?_
  rw [ContinuousAt, tendsto_iff_edist_tendsto_0]
  have hm (s : ℝ) := ((hg s).sub (hg t)).aestronglyMeasurable
  have he (s : ℝ) : edist (cut f s) (cut f t) = ∫⁻ x, ‖(g s - g t) x‖ₑ ∂μ :=
    (Lp.edist_toLp_toLp _ _ (hg s) (hg t)).trans (eLpNorm_one_eq_lintegral_eNorm (hm s))
  simp_rw [he]
  have hz : (0 : ℝ≥0∞) = ∫⁻ _ : ℝ, (0 : ℝ≥0∞) ∂μ := by simp
  rw [hz]
  refine tendsto_lintegral_filter_of_dominated_convergence'
    (fun x ↦ ‖f x‖ₑ) (Eventually.of_forall fun s ↦ (hm s).eNorm) ?_ ?_ ?_
  · refine Eventually.of_forall fun s ↦ Eventually.of_forall fun x ↦ ?_
    by_cases hs : x ∈ Iic s <;> by_cases ht : x ∈ Iic t <;> simp [g, hs, ht]
  · rw [← eLpNorm_one_eq_lintegral_eNorm (Lp.memLp f).aestronglyMeasurable]
    exact (Lp.memLp f).eLpNorm_ne_top
  · have hne : ∀ᵐ x ∂μ, x ≠ t := by rw [ae_iff]; simp
    filter_upwards [hne] with x hx
    apply tendsto_const_nhds.congr'
    rcases hx.lt_or_gt with h | h
    · filter_upwards [lt_mem_nhds h] with s hs
      simp [g, h.le, hs.le]
    · filter_upwards [gt_mem_nhds h] with s hs
      simp [g, not_le.mpr h, not_le.mpr hs]

private theorem cut_zero (f : Lp E 1 μ) : cut f 0 = 0 := by
  apply Lp.ext
  refine (MemLp.coeFn_toLp _).trans (EventuallyEq.trans ?_ (Lp.coeFn_zero _ _ _).symm)
  filter_upwards [ae_restrict_mem (measurableSet_Ioc (a := (0 : ℝ)) (b := 1))] with x hx
  exact indicator_of_notMem (not_le.mpr hx.1 : x ∉ Iic (0 : ℝ)) _

private theorem cut_one (f : Lp E 1 μ) : cut f 1 = f := by
  apply Lp.ext
  refine (MemLp.coeFn_toLp _).trans ?_
  filter_upwards [ae_restrict_mem (measurableSet_Ioc (a := (0 : ℝ)) (b := 1))] with x hx
  exact indicator_of_mem (hx.2 : x ∈ Iic (1 : ℝ)) _

private def segment (x y : Lp E 1 μ) : Path x y where
  toFun t := cut (y - x) t + x
  continuous_toFun := ((continuous_cut _).comp continuous_subtypeVal).add continuous_const
  source' := by change cut (y - x) 0 + x = x; rw [cut_zero, zero_add]
  target' := by change cut (y - x) 1 + x = y; rw [cut_one, sub_add_cancel]

/-- Changing the values of an initial segment gives a path in the
metric interval between the two functions. -/
theorem path_between (x y : Lp E 1 μ) :
    ∃ p : Path x y, ∀ t, dist x (p t) + dist (p t) y = dist x y := by
  refine ⟨segment x y, fun t ↦ between_of_choice _ _ _ ?_⟩
  change ∀ᵐ a ∂μ, (cut (y - x) t + x) a = x a ∨ (cut (y - x) t + x) a = y a
  have hc : cut (y - x) t =ᵐ[μ] (Iic t.val).indicator (⇑(y - x)) := MemLp.coeFn_toLp _
  filter_upwards [Lp.coeFn_add (cut (y - x) t) x, hc, Lp.coeFn_sub y x] with a ha hc' hs
  rw [ha, Pi.add_apply, hc']
  by_cases h : a ∈ Iic t.val
  · right
    rw [indicator_of_mem h, hs, Pi.sub_apply, sub_add_cancel]
  · left
    rw [indicator_of_notMem h, zero_add]

end Algebra

end TopologyByExample.BooleanWall
