/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.FiniteTests
public import Mathlib.Analysis.InnerProductSpace.Projection.Reflection

/-!
# Continuous sphere representatives of finite-dimensional projections

Project onto a finite-dimensional subspace and recover unit norm using
one extra orthogonal direction. At sphere points a reflection fixing
the subspace carries the original vector to this representative.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation

open Submodule
open scoped RealInnerProductSpace

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

private theorem unit_orthogonal (hi : ¬ FiniteDimensional ℝ H)
    (K : Submodule ℝ H) [FiniteDimensional ℝ K] :
    ∃ u : H, u ∈ Kᗮ ∧ ‖u‖ = 1 := by
  have hk : Kᗮ ≠ ⊥ := by
    intro hb
    have h (x : H) : x = K.starProjection x := by
      have hv := K.sub_starProjection_mem_orthogonal x
      rwa [hb, Submodule.mem_bot, sub_eq_zero] at hv
    apply hi
    apply FiniteDimensional.of_injective K.orthogonalProjectionOnto.toLinearMap
    intro x y he
    exact (h x).trans ((congrArg Subtype.val he).trans (h y).symm)
  have := Submodule.nontrivial_iff_ne_bot.mpr hk
  obtain ⟨u, hu⟩ := exists_norm_eq Kᗮ (show (0 : ℝ) ≤ 1 from zero_le_one)
  exact ⟨u, u.property, hu⟩

/-- A continuous representative in the sphere for each projection onto K. -/
theorem exists_sphere_representative (hi : ¬ FiniteDimensional ℝ H)
    (K : Submodule ℝ H) [FiniteDimensional ℝ K] :
    ∃ s : Ball H → Sphere H, @Continuous _ _ (weakBallTopology H) _ s ∧
      ∀ v : Sphere H, ∃ g : H ≃ₗᵢ[ℝ] H,
        (∀ x ∈ K, g x = x) ∧ g v.val = (s ⟨v.val, v.property.le⟩).val := by
  obtain ⟨u, hu, hn⟩ := unit_orthogonal hi K
  let P (x : Ball H) := K.starProjection x.val
  let r (x : Ball H) := Real.sqrt (1 - ‖P x‖ ^ 2)
  let w (x : Ball H) := P x + r x • u
  have hw (x) : ‖w x‖ = 1 := by
    have hp : ‖P x‖ ≤ 1 := (K.norm_starProjection_apply_le _).trans x.property
    have he : ⟪P x, r x • u⟫ = 0 := (K.mem_orthogonal _).mp
      (Kᗮ.smul_mem _ hu) _ (K.starProjection_apply_mem _)
    have hs : 0 ≤ 1 - ‖P x‖ ^ 2 := by nlinarith [norm_nonneg (P x)]
    have hq : ‖w x‖ ^ 2 = 1 := by
      unfold w
      rw [norm_add_sq_real, he, norm_smul, hn, mul_one, Real.norm_of_nonneg (by
        unfold r; positivity), Real.sq_sqrt hs]
      ring
    nlinarith [norm_nonneg (w x)]
  refine ⟨fun x ↦ ⟨w x, hw x⟩, ?_, fun v ↦ ?_⟩
  · let : TopologicalSpace (Ball H) := weakBallTopology H
    have hp : Continuous P :=
      continuous_subtypeVal.comp (continuous_weakBall_linear K.orthogonalProjectionOnto)
    exact (hp.add ((continuous_const.sub (hp.norm.pow 2)).sqrt.smul continuous_const)).subtype_mk _
  · let b : Ball H := ⟨v.val, v.property.le⟩
    refine ⟨(ℝ ∙ (v.val - w b))ᗮ.reflection, fun x hx ↦ ?_,
      reflection_sub (v.property.trans (hw b).symm)⟩
    have he : v.val - w b ∈ Kᗮ := by
      unfold w
      rw [← sub_sub]
      exact Kᗮ.sub_mem (K.sub_starProjection_mem_orthogonal _) (Kᗮ.smul_mem _ hu)
    exact reflection_mem_subspace_eq_self (mem_orthogonal_singleton_iff_inner_left.mpr
      ((K.mem_orthogonal _).mp he x hx))

end TopologyByExample.Banach.Rotation
