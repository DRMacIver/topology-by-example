/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.DFJPDiagonal
public import TopologyByExample.Theorems.Banach.Reflexivity.Basic
import TopologyByExample.Theorems.Banach.Reflexivity.LpContinuity
import TopologyByExample.Theorems.Banach.Reflexivity.LpWeakCompact
import TopologyByExample.Theorems.Banach.Reflexivity.WeakApprox
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Davis–Figiel–Johnson–Pełczyński interpolation

A weakly compact disk in a Banach space gives a reflexive interpolation
space. Its unit ball has relatively weakly compact image in the original
space by the geometric approximation estimate. This property transfers
to the stage norms and hence to their ℓ² sum. On the original disk the
interpolation norm gives the same topology as the ambient norm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology Filter

namespace TopologyByExample.Banach.BoundedDisk

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (W : BoundedDisk E)

/-- The lifting of the disk to the diagonal is norm continuous. -/
theorem continuous_embed : Continuous W.embed := by
  apply IsEmbedding.subtypeVal.continuous_iff.mpr
  have hb : Memℓp (fun n : ℕ ↦ (1 / 2 : ℝ) ^ n) 2 := by
    apply (memℓp_gen_iff (by simp)).mpr
    simpa using hasSum_weight_sq.summable
  exact continuous_lp_of_dominated (f := fun x ↦ (W.embed x).val) (by simp)
    (fun n ↦ (W.stage n).continuous.comp continuous_subtypeVal)
    hb (fun x n ↦ W.norm_stage_le x.property n)

/-- On the disk the original and interpolated topologies coincide. -/
theorem isEmbedding_embed : IsEmbedding W.embed :=
  IsEmbedding.of_comp W.continuous_embed W.inclusion.continuous IsEmbedding.subtypeVal

variable [CompleteSpace E]

/-- The projection of the unit ball is relatively weakly compact. -/
theorem isCompact_weak_closure_inclusion (hw : IsCompact (toWeakSpace ℝ E '' W.carrier)) :
    IsCompact (closure (toWeakSpace ℝ E '' (W.inclusion '' closedBall 0 1))) := by
  apply isCompact_weak_closure_of_approx
    (W.inclusion.lipschitzWith.isBounded_image isBounded_closedBall)
  intro ε hε
  have ht := tendsto_pow_atTop_nhds_zero_of_lt_one
    (show (0 : ℝ) ≤ 1 / 2 by norm_num) (by norm_num)
  obtain ⟨n, hn⟩ := (ht.eventually (gt_mem_nhds (half_pos hε))).exists
  let c := 2 * (2 : ℝ) ^ n
  refine ⟨(c • ·) '' W.carrier, ?_, ?_⟩
  · have hc : Continuous fun x : WeakSpace ℝ E ↦ c • x := continuous_const.smul continuous_id
    simpa only [image_image, map_smul] using hw.image hc
  · rintro _ ⟨x, hx, rfl⟩
    have hu : ‖W.stage n (W.inclusion x)‖ ≤ 1 := by
      rw [stage_inclusion]
      exact (lp.norm_apply_le_norm (by simp) x.val n).trans (mem_closedBall_zero_iff.mp hx)
    obtain ⟨y, hy, h⟩ := W.exists_approx hu
    exact ⟨_, mem_image_of_mem _ hy, h.trans (by linarith)⟩

/-- The **Davis–Figiel–Johnson–Pełczyński interpolation theorem**.
An interpolated space obtained from a weakly compact disk is reflexive. -/
theorem isReflexive_interpolation (hw : IsCompact (toWeakSpace ℝ E '' W.carrier)) :
    IsReflexive W.Interpolation := by
  refine isReflexive_submodule_of_isCompact_weak W.diagonal W.isClosed_diagonal ?_
  refine isCompact_weak_closure_lp (by simp) (by simp)
    (W.diagonal.subtypeL.lipschitzWith.isBounded_image isBounded_closedBall) ?_
  intro i
  have h := isCompact_weak_closure_image (W.isCompact_weak_closure_inclusion hw)
    (W.stage i).toContinuousLinearMap
  rw [image_image (f := W.inclusion)] at h
  simp only [ContinuousLinearEquiv.coe_coe, stage_inclusion] at h
  rw [image_image (f := W.diagonal.subtype)]
  exact h

end TopologyByExample.Banach.BoundedDisk
