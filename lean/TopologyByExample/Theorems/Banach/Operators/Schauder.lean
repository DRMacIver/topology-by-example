/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.DoubleDual
public import Mathlib.Analysis.Normed.Operator.Compact.Basic
import Mathlib.Tactic.Linarith

/-!
# Schauder's theorem on compact transposes

For a compact operator T the transpose on the dual unit ball is
continuous from the weak-star topology to the norm topology. This
follows by approximating the image of the original unit ball by a
finite net. Banach–Alaoglu gives compactness of the transpose.
When the target is complete the converse follows by passing to the
bidual and using the closed embedding of the target there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Metric NormedSpace Filter Set Topology

namespace TopologyByExample.Banach

variable {𝕜 E F : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup F] [NormedSpace 𝕜 F]

/-- The transpose acting on the continuous duals. -/
def transpose (T : E →L[𝕜] F) : StrongDual 𝕜 F →L[𝕜] StrongDual 𝕜 E :=
  (ContinuousLinearMap.compL 𝕜 E F 𝕜).flip T

/-- Evaluation of the transpose. -/
@[simp]
theorem transpose_apply (T : E →L[𝕜] F) (f : StrongDual 𝕜 F) (x : E) :
    transpose T f x = f (T x) := rfl

variable {T : E →L[𝕜] F}

local notation "B" => (WeakDual.toStrongDual ⁻¹' closedBall (0 : StrongDual 𝕜 F) 1)

/-- Compactness makes the transpose weak-star to norm continuous
on the unit ball. -/
theorem continuous_transpose_on_dual_ball (hT : IsCompactOperator T) :
    Continuous (fun f : B ↦ transpose T f.val.toStrongDual) := by
  have hle (f : B) (y z : F) : dist (f.val y) (f.val z) ≤ dist y z := by
    have hf : ‖f.val.toStrongDual‖ ≤ 1 := mem_closedBall_zero_iff.mp f.property
    rw [dist_eq_norm, dist_eq_norm, ← map_sub]
    exact (f.val.toStrongDual.le_opNorm _).trans (mul_le_of_le_one_left (norm_nonneg _) hf)
  refine continuous_iff_continuousAt.mpr fun f ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  obtain ⟨K, hK, hsub⟩ := IsCompactOperator.image_closedBall_subset_compact
    (f := T.toLinearMap) hT 1
  have hp : 0 < ε / 4 := by positivity
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover (fun y ↦ ball y (ε / 4))
    (fun _ ↦ isOpen_ball) (fun y _ ↦ mem_iUnion.mpr ⟨y, mem_ball_self hp⟩)
  have hv : ∀ᶠ g : B in 𝓝 f, ∀ y ∈ s, dist (g.val y) (f.val y) < ε / 4 := by
    refine s.finite_toSet.eventually_all.mpr fun y _ ↦ ?_
    exact Metric.tendsto_nhds.mp
      ((WeakDual.continuous_eval continuous_subtypeVal y).tendsto f) _ hp
  filter_upwards [hv] with g hg
  rw [dist_eq_norm]
  refine lt_of_le_of_lt (b := 3 * (ε / 4))
    (ContinuousLinearMap.opNorm_le_of_unit_norm (by positivity) fun x hx ↦ ?_) (by linarith)
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hs (hsub
    (mem_image_of_mem _ (mem_closedBall_zero_iff.mpr hx.le))))
  have hd : dist (T x) y < ε / 4 := mem_ball.mp hxy
  change ‖g.val (T x) - f.val (T x)‖ ≤ _
  rw [← dist_eq_norm]
  refine (dist_triangle4 _ (g.val y) (f.val y) _).trans ?_
  linarith only [hg y hy, hle g (T x) y, hle f y (T x), hd, dist_comm y (T x)]

/-- The transpose of a compact operator is compact. -/
theorem isCompactOperator_transpose (hT : IsCompactOperator T) :
    IsCompactOperator (transpose T) := by
  have : CompactSpace B := isCompact_iff_compactSpace.mp (WeakDual.isCompact_closedBall _ _)
  refine (isCompactOperator_iff_image_closedBall_subset_compact
    (transpose T).toLinearMap zero_lt_one).mpr
      ⟨_, isCompact_range (continuous_transpose_on_dual_ball hT), ?_⟩
  rintro _ ⟨f, hf, rfl⟩
  exact ⟨⟨f.toWeakDual, hf⟩, rfl⟩

/-- **Schauder's theorem** over the real or complex field. -/
theorem isCompactOperator_iff_transpose [CompleteSpace F] :
    IsCompactOperator T ↔ IsCompactOperator (transpose T) := by
  refine ⟨isCompactOperator_transpose, fun h ↦ ?_⟩
  obtain ⟨K, hK, hmem⟩ := isCompactOperator_transpose h
  let j := inclusionInDoubleDualLi (E := F) 𝕜
  exact ⟨_, j.isometry.isClosedEmbedding.isCompact_preimage hK,
    (inclusionInDoubleDual 𝕜 E).continuous.tendsto' 0 0 (map_zero _) hmem⟩

end TopologyByExample.Banach
