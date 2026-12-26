/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Truncate
public import Mathlib.Topology.DenseEmbedding
public import Mathlib.Analysis.Normed.Group.Uniform
import Mathlib.Topology.Instances.ENNReal.Lemmas
import Mathlib.Topology.MetricSpace.Sequences

/-!
# Compactification by bounded translates

Taking the pointwise closure of the bounded translation kernel embeds a
normed group densely in a compact Hausdorff space. The limit functions
are still 1-Lipschitz, so countably many evaluations suffice for
separable groups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Banach.HasStableNorm

variable {E : Type*} [NormedAddCommGroup E]

/-- The compactification by bounded translates of the norm. -/
abbrev Hull (E : Type*) [NormedAddCommGroup E] :=
  ↥(closure (range (kernel : E → E → ℝ)))

/-- A vector gives a point in the compactification. -/
noncomputable def point (x : E) : Hull E := ⟨kernel x, subset_closure (mem_range_self x)⟩

/-- Evaluation at a fixed vector is continuous. -/
theorem continuous_eval (x : E) : Continuous (fun z : Hull E ↦ z.val x) :=
  (continuous_apply x).comp continuous_subtypeVal

/-- Each translate is 1-Lipschitz. -/
theorem lipschitz_kernel (x : E) : LipschitzWith 1 (kernel x) := by
  refine LipschitzWith.min_const (LipschitzWith.norm ?_) 1
  exact (isometry_add_left x).lipschitzWith

/-- Pointwise limits preserve the Lipschitz constant. -/
theorem lipschitz_eval (z : Hull E) : LipschitzWith 1 z.val :=
  closure_minimal (range_subset_iff.mpr lipschitz_kernel)
    (isClosed_setOfPred_lipschitzWith 1) z.property

/-- All functions in the compactification are bounded in absolute value by one. -/
theorem abs_eval_le (z : Hull E) (x : E) : |z.val x| ≤ 1 :=
  closure_minimal (range_subset_iff.mpr fun y ↦ abs_kernel_le y x)
    (isClosed_le (continuous_apply x).abs continuous_const) z.property

instance : CompactSpace (Hull E) := by
  unfold Hull
  rw [← isCompact_iff_compactSpace]
  apply (isCompact_univ_pi (s := fun _ : E ↦ Icc (-1 : ℝ) 1)
    (fun _ ↦ isCompact_Icc)).of_isClosed_subset isClosed_closure
  exact fun f hf x _ ↦ abs_le.mp (abs_eval_le ⟨f, hf⟩ x)

/-- The kernel induces the original topology in the pointwise product. -/
theorem isEmbedding_kernel : IsEmbedding (kernel : E → E → ℝ) := by
  have hc : Continuous (kernel : E → E → ℝ) := by
    refine continuous_pi fun y ↦ ?_
    exact (lipschitz_kernel y).continuous.congr fun x ↦ kernel_comm y x
  refine IsInducing.isEmbedding (isInducing_iff_nhds.mpr fun x ↦
    le_antisymm (tendsto_iff_comap.mp (hc.tendsto x)) ?_)
  refine Metric.nhds_basis_ball.ge_iff.mpr fun ε hε ↦ ?_
  have ht : Tendsto (fun y ↦ kernel y (-x)) (comap kernel (𝓝 (kernel x)))
      (𝓝 (kernel x (-x))) := 
    ((continuous_apply (-x)).tendsto (kernel x)).comp (tendsto_comap (f := kernel))
  have h : kernel x (-x) < min ε 1 := by simp [kernel, hε]
  filter_upwards [ht.eventually (gt_mem_nhds h)] with y hy
  rw [Metric.mem_ball, dist_eq_norm, sub_eq_add_neg]
  change min ‖y + -x‖ 1 < min ε 1 at hy
  exact (min_lt_iff.mp hy).elim (fun h' ↦ h'.trans_le (min_le_left _ _))
    (fun h' ↦ False.elim ((min_le_right _ _).not_gt h'))

/-- The group embeds densely in the compactification. -/
theorem denseEmbedding_point : IsDenseEmbedding (point : E → Hull E) := by
  refine ⟨⟨(IsInducing.subtypeVal.of_comp_iff (f := point)).mp
    isEmbedding_kernel.isInducing, ?_⟩, fun _ _ h ↦
      isEmbedding_kernel.injective (congrArg Subtype.val h)⟩
  intro z
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, ← range_comp]
  exact z.property

/-- A countable dense set of vectors separates the points of the compactification. -/
instance [SeparableSpace E] : SecondCountableTopology (Hull E) := by
  let f : Hull E → ℕ → ℝ := fun z n ↦ z.val (denseSeq E n)
  have hc : Continuous f := continuous_pi fun _ ↦ continuous_eval _
  have hi : Function.Injective f := by
    intro z w h
    exact Subtype.ext ((denseRange_denseSeq E).equalizer (lipschitz_eval z).continuous
      (lipschitz_eval w).continuous h)
  exact (hc.isClosedEmbedding hi).isEmbedding.secondCountableTopology

end TopologyByExample.Banach.HasStableNorm
