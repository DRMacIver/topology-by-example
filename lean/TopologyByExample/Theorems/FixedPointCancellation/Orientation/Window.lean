/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Window
public import TopologyByExample.Theorems.FixedPointIsotopy
public import TopologyByExample.Theorems.FixedPointChart
import TopologyByExample.Theorems.TorusTrick.Parametric.Local

/-!
# Reading a stationary isotopy in coordinates

At a point fixed throughout an isotopy, all tracks starting in a
sufficiently small ball stay in the same chart. Rescale so the final
affine formula holds on the unit ball and use extended inverse
coordinates on the compact region containing those tracks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {X E : Type} [MetricSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
    [ProperSpace E] [TietzeExtension.{0, 0} E]
    {e : E → X} {x : E} {A : E →ₗ[ℝ] E} {J : Isotopy X}

/-- A common scaled chart for the whole isotopy on a small ball, retaining
the final linear part. The coordinate map need only represent the isotopy
on the closed unit ball. -/
theorem Germ.motion_window (hg : Germ (J.map 1) e x A) (he : IsOpenEmbedding e)
    (hJ : ∀ t, J.map t (e x) = e x) :
    ∃ (c : E ≃ₜ E) (v : C(I × E, E)), c 0 = x ∧
      (∀ (B : E →ₗ[ℝ] E) y, c (B y) = x + B (c y - x)) ∧
      (∀ t y, ‖y‖ ≤ 1 → e (c (v (t, y))) = J.map t (e (c y))) ∧
      ∀ y, ‖y‖ ≤ 1 → v (1, y) = A y := by
  have ht : Tendsto (fun y ↦ e (x + y)) (𝓝 0) (𝓝 (e x)) := by
    have hc : Continuous fun y ↦ e (x + y) :=
      he.continuous.comp (continuous_const.add continuous_id)
    simpa only [add_zero] using hc.tendsto 0
  have hu := ht.eventually (J.uniform_nhds hJ (he.image_mem_nhds.mpr (ball_mem_nhds x one_pos)))
  obtain ⟨r, hr, hs⟩ := nhds_basis_closedBall.mem_iff.mp (hu.and hg.centred)
  let c : E ≃ₜ E := (Homeomorph.smulOfNeZero r hr.ne').trans (Homeomorph.addLeft x)
  have hc (y) : c y = x + r • y := rfl
  have hy (y : E) (h : ‖y‖ ≤ 1) : r • y ∈ closedBall 0 r := by
    rw [mem_closedBall_zero_iff, norm_smul, Real.norm_of_nonneg hr.le]
    exact mul_le_of_le_one_right hr.le h
  obtain ⟨w, hw⟩ := inverse_on_compact (he.comp c.isOpenEmbedding)
    ((isCompact_closedBall x 1).image c.symm.continuous)
  let k : C(I × E, X) := ⟨fun p ↦ J.map p.1 (e (c p.2)), J.continuous.comp
    (continuous_fst.prodMk (he.continuous.comp (c.continuous.comp continuous_snd)))⟩
  have hv (t : I) (y : E) (h : ‖y‖ ≤ 1) :
      e (c ((w.comp k) (t, y))) = J.map t (e (c y)) := by
    obtain ⟨z, hz, hze⟩ := (hs (hy y h)).1 t
    have hi : w (e z) = c.symm z := by
      have hi' := hw _ (mem_image_of_mem c.symm (ball_subset_closedBall hz))
      rwa [Function.comp_apply, c.apply_symm_apply] at hi'
    change e (c (w (J.map t (e (c y))))) = _
    rw [hc y, ← hze, hi, c.apply_symm_apply]
  refine ⟨c, w.comp k, by rw [hc, smul_zero, add_zero], ?_, hv, ?_⟩
  · intro B y
    rw [hc, hc, add_sub_cancel_left, map_smul]
  intro y h
  apply c.injective
  apply he.injective
  rw [hv 1 y h, hc, hc, ← map_smul]
  exact (hs (hy y h)).2

end TopologyByExample.FixedPointIndex.Cancellation
