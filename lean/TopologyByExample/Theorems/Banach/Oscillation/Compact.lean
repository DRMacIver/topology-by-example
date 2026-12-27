/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Oscillation.Strong
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Analysis.Normed.Operator.BoundedLinearMaps
public import Mathlib.Analysis.RCLike.Lemmas

/-!
# Compactness of finite-dimensional isometry groups

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Oscillation.Strong

open TopologicalSpace

variable {𝕜 E : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [FiniteDimensional 𝕜 E]

/-- Each finite-dimensional orthogonal or unitary group is compact in
the strong operator topology. -/
scoped instance compactSpace : CompactSpace (E ≃ₗᵢ[𝕜] E) := by
  let := FiniteDimensional.proper 𝕜 (E →L[𝕜] E)
  let C := {u : E →L[𝕜] E | ∀ x, ‖u x‖ = ‖x‖}
  have hc : IsClosed C := by
    simp only [C, Set.ofPred_forall]
    exact isClosed_iInter fun x ↦
      isClosed_eq (Continuous.clm_apply (f := id) (g := fun _ ↦ x) continuous_id
        continuous_const).norm continuous_const
  have hk : IsCompact C := by
    refine (isCompact_closedBall (0 : E →L[𝕜] E) 1).of_isClosed_subset hc fun u hu ↦ ?_
    rw [Metric.mem_closedBall, dist_zero_right]
    exact u.opNorm_le_bound zero_le_one fun x ↦ by rw [hu x, one_mul]
  let := isCompact_iff_compactSpace.mp hk
  let iso : C → E →ₗᵢ[𝕜] E := fun u ↦ ⟨u.val.toLinearMap, u.property⟩
  let e : C → E ≃ₗᵢ[𝕜] E := fun u ↦ LinearIsometryEquiv.ofSurjective (iso u)
    (LinearMap.surjective_of_injective (f := (iso u).toLinearMap) (iso u).injective)
  have he : Continuous e := continuous_iff.mpr fun x ↦
    continuous_subtypeVal.clm_apply continuous_const
  exact Surjective.compactSpace he fun u ↦ ⟨⟨u.toContinuousLinearEquiv.toContinuousLinearMap,
    u.norm_map⟩, DFunLike.ext _ _ fun _ ↦ rfl⟩

scoped instance secondCountableTopology : SecondCountableTopology (E ≃ₗᵢ[𝕜] E) := by
  let := FiniteDimensional.proper 𝕜 E
  let b := Module.finBasis 𝕜 E
  let Φ := fun (u : E ≃ₗᵢ[𝕜] E) i ↦ u (b i)
  have hc : Continuous Φ := continuous_pi fun i ↦ continuous_eval _
  have hi : Injective Φ := by
    intro u v h
    have he : u.toLinearEquiv.toLinearMap = v.toLinearEquiv.toLinearMap :=
      b.ext fun i ↦ congrFun h i
    exact DFunLike.ext _ _ fun x ↦ LinearMap.congr_fun he x
  exact (hc.isClosedEmbedding hi).isEmbedding.secondCountableTopology

end TopologyByExample.Banach.Oscillation.Strong
