/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.Compactification.StoneCech
import Mathlib.Topology.DenseEmbedding

/-!
# Bounded continuous functions and the Stone–Čech compactification

The functions with relatively compact range are exactly the restrictions
of continuous functions on the Stone–Čech compactification. Restriction
is a linear isometry and is onto for proper normed targets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Metric
open scoped BoundedContinuousFunction

namespace TopologyByExample.BanachCK

variable {X : Type*} [TopologicalSpace X] {𝕜 E : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]

/-- Restriction to the dense canonical image of X in its Stone–Čech compactification. -/
def stoneCechRestriction : C(StoneCech X, E) →ₗᵢ[𝕜] (X →ᵇ E) where
  toFun f := (BoundedContinuousFunction.mkOfCompact f).compContinuous
    ⟨stoneCechUnit, continuous_stoneCechUnit⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  norm_map' f := by
    let g := (BoundedContinuousFunction.mkOfCompact f).compContinuous
      (⟨stoneCechUnit, continuous_stoneCechUnit⟩ : C(X, StoneCech X))
    refine le_antisymm
      ((g.norm_le (norm_nonneg _)).mpr fun x ↦ f.norm_coe_le_norm (stoneCechUnit x))
      ((ContinuousMap.norm_le f (norm_nonneg g)).mpr fun y ↦ ?_)
    exact denseRange_stoneCechUnit.induction_on y
      (isClosed_le f.continuous.norm continuous_const) fun x ↦ g.norm_coe_le_norm x

/-- Evaluation of the restriction. -/
@[simp]
theorem stoneCechRestriction_apply (f : C(StoneCech X, E)) (x : X) :
    stoneCechRestriction (𝕜 := 𝕜) f x = f (stoneCechUnit x) := rfl

/-- The range of restriction consists of the maps with relatively compact range. -/
theorem mem_range_stoneCechRestriction_iff (f : X →ᵇ E) :
    f ∈ range (stoneCechRestriction (𝕜 := 𝕜)) ↔ IsCompact (closure (range f)) := by
  constructor
  · rintro ⟨g, rfl⟩
    have hc := isCompact_range g.continuous
    exact hc.of_isClosed_subset isClosed_closure (closure_minimal
      (by rintro _ ⟨x, rfl⟩; exact ⟨stoneCechUnit x, rfl⟩) hc.isClosed)
  · intro hc
    have : CompactSpace (closure (range f)) := isCompact_iff_compactSpace.mp hc
    let g : X → closure (range f) := fun x ↦ ⟨f x, subset_closure (mem_range_self x)⟩
    have hg : Continuous g := f.continuous.subtype_mk _
    refine ⟨⟨fun y ↦ (stoneCechExtend hg y).val, (continuous_stoneCechExtend hg).subtypeVal⟩,
      BoundedContinuousFunction.ext fun x ↦ ?_⟩
    exact congrArg Subtype.val (stoneCechExtend_stoneCechUnit hg x)

variable [ProperSpace E]

/-- Restriction is surjective when every bounded set of the target is relatively compact. -/
theorem surjective_stoneCechRestriction :
    Surjective (stoneCechRestriction (𝕜 := 𝕜) (X := X) (E := E)) := by
  intro f
  apply (mem_range_stoneCechRestriction_iff (𝕜 := 𝕜) f).mpr
  refine (isCompact_closedBall (0 : E) ‖f‖).of_isClosed_subset isClosed_closure
    (closure_minimal ?_ isClosed_closedBall)
  rintro _ ⟨x, rfl⟩
  rw [mem_closedBall, dist_zero_right]
  exact f.norm_coe_le_norm x

/-- The Stone–Čech representation of bounded continuous functions with proper target. -/
def stoneCechEquiv : C(StoneCech X, E) ≃ₗᵢ[𝕜] (X →ᵇ E) :=
  LinearIsometryEquiv.ofSurjective stoneCechRestriction surjective_stoneCechRestriction

/-- The representing extension agrees at every point of X. -/
@[simp]
theorem stoneCechEquiv_symm_apply (f : X →ᵇ E) (x : X) :
    (stoneCechEquiv (𝕜 := 𝕜)).symm f (stoneCechUnit x) = f x :=
  DFunLike.congr_fun ((stoneCechEquiv (𝕜 := 𝕜)).apply_symm_apply f) x

end TopologyByExample.BanachCK
