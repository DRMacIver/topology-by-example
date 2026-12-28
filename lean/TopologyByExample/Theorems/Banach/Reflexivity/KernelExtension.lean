/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.KernelHull
public import TopologyByExample.Theorems.Banach.Reflexivity.PointwiseWeak

/-!
# Extension of a stable kernel

Commuting ultralimits make the kernel extend separately continuously
to both compactified variables. For a separable group the extensions
form a weakly compact family of continuous functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Banach.HasStableNorm

variable {E : Type*} [NormedAddCommGroup E]

/-- Every point of the compactification comes from an ultrafilter on the group. -/
theorem exists_tendsto_point (z : Hull E) :
    ∃ p : Ultrafilter E, Tendsto point p (𝓝 z) := by
  have := denseEmbedding_point.isDenseInducing.comap_nhds_neBot z
  exact ⟨Ultrafilter.of (comap point (𝓝 z)), tendsto_iff_comap.mpr (Ultrafilter.of_le _)⟩

variable {z w : Hull E} {p q : Ultrafilter E}

/-- The extension formula is symmetric in the two ultrafilters. -/
theorem limUnder_eval_eq (h : HasStableNorm E)
    (hp : Tendsto point p (𝓝 z)) (hq : Tendsto point q (𝓝 w)) :
    limUnder p w.val = limUnder q z.val := by
  have hl (x : E) : limUnder q.toFilter (fun y ↦ kernel x y) = w.val x := by
    apply Filter.Tendsto.limUnder_eq
    exact (((continuous_eval x).tendsto w).comp hq).congr' (Eventually.of_forall
      fun y ↦ kernel_comm y x)
  have hr (y : E) : limUnder p.toFilter (fun x ↦ kernel x y) = z.val y :=
    (((continuous_eval y).tendsto z).comp hp).limUnder_eq
  simpa only [hl, hr] using h.kernel_commute p q

/-- The extension value is independent of the choice of approximating ultrafilter. -/
theorem tendsto_eval (h : HasStableNorm E) (z : Hull E) (hq : Tendsto point q (𝓝 w)) :
    Tendsto w.val (comap point (𝓝 z)) (𝓝 (limUnder q z.val)) := by
  rw [tendsto_iff_ultrafilter]
  intro p hp
  rw [← h.limUnder_eval_eq (tendsto_iff_comap.mpr hp) hq]
  exact tendsto_ultralimit_of_abs_le p (abs_eval_le w)

/-- The continuous extension of a limit function to the compactification. -/
noncomputable def extendEval (h : HasStableNorm E) (z : Hull E) : C(Hull E, ℝ) :=
  ⟨denseEmbedding_point.isDenseInducing.extend z.val,
    denseEmbedding_point.isDenseInducing.continuous_extend fun w ↦ by
      obtain ⟨p, hp⟩ := exists_tendsto_point z
      exact ⟨_, h.tendsto_eval w hp⟩⟩

/-- On the dense subgroup the extension gives the original function. -/
theorem extendEval_point (h : HasStableNorm E) (z : Hull E) (x : E) :
    h.extendEval z (point x) = z.val x :=
  denseEmbedding_point.isDenseInducing.extend_eq (lipschitz_eval z).continuous x

/-- Symmetry makes the extended kernel separately continuous. -/
theorem extendEval_comm (h : HasStableNorm E) (z w : Hull E) :
    h.extendEval z w = h.extendEval w z := by
  obtain ⟨p, hp⟩ := exists_tendsto_point z
  have ht : Tendsto w.val p (𝓝 (h.extendEval w z)) := by
    refine (((h.extendEval w).continuous.tendsto _).comp hp).congr' ?_
    exact Eventually.of_forall fun x ↦ h.extendEval_point w x
  exact (denseEmbedding_point.isDenseInducing.extend_eq_of_tendsto
    (h.tendsto_eval w hp)).trans ht.limUnder_eq

/-- Uniform bound for the kernel extensions. -/
theorem norm_extendEval_le (h : HasStableNorm E) (z : Hull E) : ‖h.extendEval z‖ ≤ 1 := by
  refine (ContinuousMap.norm_le _ (by norm_num : (0 : ℝ) ≤ 1)).mpr fun w ↦ ?_
  obtain ⟨p, hp⟩ := exists_tendsto_point w
  refine le_of_tendsto (((h.extendEval z).continuous.tendsto _).comp hp).norm ?_
  refine Eventually.of_forall fun x ↦ ?_
  simpa only [Function.comp_apply, extendEval_point, Real.norm_eq_abs] using abs_eval_le z x

/-- For a separable group the family of extensions is continuous in the weak topology. -/
theorem continuous_weak_extendEval [SeparableSpace E] (h : HasStableNorm E) :
    Continuous (toWeakSpace ℝ C(Hull E, ℝ) ∘ h.extendEval) :=
  continuous_weak_of_pointwise h.norm_extendEval_le fun w ↦
    (h.extendEval w).continuous.congr fun z ↦ h.extendEval_comm w z

/-- The extended kernel has weakly compact range. -/
theorem isCompact_weak_extendEval [SeparableSpace E] (h : HasStableNorm E) :
    IsCompact (range (toWeakSpace ℝ C(Hull E, ℝ) ∘ h.extendEval)) :=
  isCompact_range h.continuous_weak_extendEval

end TopologyByExample.Banach.HasStableNorm
