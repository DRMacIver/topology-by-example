/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.MeasureTheory.Measure.SeparableMeasure
import Mathlib.MeasureTheory.Function.LpSpace.Complete
import Mathlib.MeasureTheory.Function.LpSpace.Indicator
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Data.ZMod.Basic

/-!
# The ambient Boolean group for van Mill's example

We realise the measure algebra of the unit interval as the additive group of integrable
functions taking values in the two-element group. Cutting off a function at a variable
endpoint gives a path from zero which stays within the original norm bound. In particular
every open ball is path connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open MeasureTheory Filter Set Topology
open scoped ENNReal unitInterval

noncomputable section

namespace TopologyByExample.VanMill

private abbrev μ : Measure ℝ := volume.restrict (Ioc 0 1)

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

private theorem segment_dist_le (x y : Lp E 1 μ) (t : I) :
    dist (segment x y t) x ≤ dist y x := by
  change dist (cut (y - x) t + x) x ≤ _
  rw [dist_eq_norm, add_sub_cancel_right, dist_eq_norm, cut, Lp.norm_toLp, Lp.norm_def]
  exact ENNReal.toReal_mono (Lp.memLp _).eLpNorm_ne_top
    (eLpNorm_indicator_le _ measurableSet_Iic.nullMeasurableSet)

private def bitNorm : AddGroupNorm (ZMod 2) where
  toFun x := if x = 0 then 0 else 1
  map_zero' := by simp
  add_le' x y := by
    by_cases hx : x = 0
    · simp [hx]
    by_cases hy : y = 0
    · simp [hy]
    simp only [ite_eq_right hx, ite_eq_right hy]
    split <;> norm_num
  neg' x := by simp
  eq_zero_of_map_eq_zero' x := by simp

/-- A nontrivial Polish Boolean group with paths globally and locally. -/
public theorem exists_ambient :
    ∃ (G : Type) (_ : AddCommGroup G) (_ : TopologicalSpace G),
      IsTopologicalAddGroup G ∧ PolishSpace G ∧ Nontrivial G ∧ PathConnectedSpace G ∧
      LocallyPathConnectedSpace G ∧ ∀ x : G, x + x = 0 := by
  let := bitNorm.toNormedAddCommGroup
  let G := Lp (ZMod 2) 1 μ
  have : Fact ((1 : ℝ≥0∞) ≠ ∞) := ⟨ENNReal.one_ne_top⟩
  refine ⟨G, inferInstance, inferInstance, inferInstance, inferInstance, ?_,
    ⟨inferInstance, fun x y ↦ ⟨segment x y⟩⟩, ?_, ?_⟩
  · refine ⟨Lp.const 1 μ (1 : ZMod 2), 0, ?_⟩
    intro h
    have hnorm := Lp.norm_const' (μ := μ) (1 : ZMod 2) (p := 1) one_ne_zero ENNReal.one_ne_top
    simp [h, μ, Measure.real] at hnorm
    exact one_ne_zero (norm_eq_zero.mp hnorm.symm)
  · refine LocallyPathConnectedSpace.of_bases (fun x ↦ Metric.nhds_basis_ball (x := x))
      fun x _ hr ↦ ⟨x, Metric.mem_ball_self hr, fun y hy ↦ ⟨segment x y, fun t ↦ ?_⟩⟩
    exact Metric.mem_ball.mpr ((segment_dist_le x y t).trans_lt (Metric.mem_ball.mp hy))
  · intro f
    apply Lp.ext
    refine (Lp.coeFn_add f f).trans (EventuallyEq.trans ?_ (Lp.coeFn_zero _ _ _).symm)
    have h : ∀ z : ZMod 2, z + z = 0 := by decide
    exact Eventually.of_forall fun x ↦ h (f x)

end TopologyByExample.VanMill
