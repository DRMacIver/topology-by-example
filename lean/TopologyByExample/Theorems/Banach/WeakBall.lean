/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.WeakDual
public import Mathlib.Analysis.Normed.Module.HahnBanach
public import Mathlib.Topology.ContinuousMap.Compact

/-!
# The canonical representation on the weak-star dual ball

Evaluation is a linear isometry into the continuous scalar functions on
a compact Hausdorff space. No completeness hypothesis is needed, and for
a separable normed space the compactum is metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric TopologicalSpace

namespace TopologyByExample.Banach

variable (𝕜 E : Type*) [RCLike 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]

/-- The closed unit ball of the continuous dual, with its weak-star topology. -/
def weakStarBall : Set (WeakDual 𝕜 E) :=
  WeakDual.toStrongDual ⁻¹' closedBall (0 : StrongDual 𝕜 E) 1

/-- The weak-star dual ball is compact by Banach–Alaoglu. -/
theorem isCompact_weakStarBall : IsCompact (weakStarBall 𝕜 E) :=
  WeakDual.isCompact_closedBall 0 1

instance : CompactSpace (weakStarBall 𝕜 E) :=
  isCompact_iff_compactSpace.mp (isCompact_weakStarBall 𝕜 E)

instance [SeparableSpace E] : MetrizableSpace (weakStarBall 𝕜 E) :=
  WeakDual.metrizable_of_isCompact 𝕜 E _ (isCompact_weakStarBall 𝕜 E)

/-- Norm-preserving representation on the weak-star ball, by evaluation. -/
def weakStarBallIsometry : E →ₗᵢ[𝕜] C(weakStarBall 𝕜 E, 𝕜) where
  toFun x := ⟨fun u ↦ u.val x, WeakDual.continuous_eval continuous_subtypeVal x⟩
  map_add' x y := ContinuousMap.ext fun u ↦ map_add u.val x y
  map_smul' a x := ContinuousMap.ext fun u ↦ map_smul u.val a x
  norm_map' x := by
    refine le_antisymm ((ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun u ↦ ?_) ?_
    · let f := WeakDual.toStrongDual u.val
      have hf : ‖f‖ ≤ 1 := mem_closedBall_zero_iff.mp u.property
      exact (f.le_opNorm x).trans (mul_le_of_le_one_left (norm_nonneg _) hf)
    obtain ⟨f, hf, he⟩ := exists_dual_vector'' 𝕜 x
    let u : weakStarBall 𝕜 E := ⟨StrongDual.toWeakDual f, mem_closedBall_zero_iff.mpr hf⟩
    refine le_trans ?_ (ContinuousMap.norm_coe_le_norm _ u)
    change ‖x‖ ≤ ‖f x‖
    rw [he, RCLike.norm_ofReal, abs_norm]

/-- The representation acts by evaluation of the dual functional. -/
@[simp]
theorem weakStarBallIsometry_apply (x : E) (u : weakStarBall 𝕜 E) :
    weakStarBallIsometry 𝕜 E x u = u.val x := rfl

end TopologyByExample.Banach
