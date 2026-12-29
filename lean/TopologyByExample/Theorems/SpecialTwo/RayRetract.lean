/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecialTwo.Extension
public import TopologyByExample.Theorems.SpecialTwo.Rays
public import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional

/-!
# A retraction of the stabilizer onto a smaller general linear group

An operator preserving a positive ray also preserves the complex line
it spans. Applying the operator to the orthogonal hyperplane and then
projecting back describes the induced invertible map on the quotient.
This retracts extension by the identity on the line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SpecialTwo.General

open NormedSpace Metric CWGBundle

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℂ E]

open scoped InnerProductSpace

/-- Complex hyperplane complementary to the fixed line. -/
abbrev Hyperplane (u : S E) := (ℂ ∙ u.val)ᗮ

variable (u : S E)

/-- The split embedding of the orthogonal hyperplane. -/
def planeSplit : Split (Hyperplane u) E where
  i := (Hyperplane u).subtype
  p := (Hyperplane u).orthogonalProjectionOnto.toLinearMap
  left := Submodule.orthogonalProjectionOnto_mem_subspace_eq_self

theorem planeSplit_pole : (planeSplit u).p u.val = 0 :=
  Submodule.orthogonalProjectionOnto_orthogonalComplement_singleton_eq_zero _

theorem planeSplit_kernel (x : E) :
    (planeSplit u).p x = 0 ↔ x ∈ ℂ ∙ u.val := by
  change (Hyperplane u).orthogonalProjectionOnto x = 0 ↔ _
  rw [Submodule.orthogonalProjectionOnto_eq_zero_iff, Hyperplane, Submodule.orthogonal_orthogonal]

variable [NormedSpace ℝ E] [IsScalarTower ℝ ℂ E]

attribute [local instance] rays

/-- Stabilizer of the positive ray through a unit vector. -/
abbrev Ray := MulAction.stabilizer (General E) u

theorem preserve_kernel (g : Ray u) {x : E} (hx : (planeSplit u).p x = 0) :
    (planeSplit u).p (g.val.val x) = 0 := by
  obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp ((planeSplit_kernel u _).mp hx)
  rw [map_smul, map_smul, fixes_ray (MulAction.mem_stabilizer_iff.mp g.property),
    RCLike.real_smul_eq_coe_smul (K := ℂ), map_smul, planeSplit_pole, smul_zero, smul_zero]

/-- The lower block relative to the fixed line. -/
def lower (g : Ray u) : Module.End ℂ (Hyperplane u) :=
  (planeSplit u).p.comp (g.val.val.toLinearMap.comp (planeSplit u).i)

theorem lower_injective (g : Ray u) : Function.Injective (lower u g) := by
  apply (injective_iff_map_eq_zero _).mpr
  intro x hx
  have he := preserve_kernel u g⁻¹ (x := g.val.val ((planeSplit u).i x)) hx
  change (planeSplit u).p ((g.val⁻¹).val (g.val.val _)) = 0 at he
  rwa [inv_apply, Split.left] at he

variable [FiniteDimensional ℂ E]

/-- Project the ray stabilizer to the general linear group of the hyperplane. -/
def retract : C(Ray u, General (Hyperplane u)) where
  toFun g := ofLinear _ (lower_injective u g)
  continuous_toFun := by
    refine continuous_iff.mpr fun x ↦ ?_
    exact (planeSplit u).p.continuous_of_finiteDimensional.comp
      ((continuous_apply ((planeSplit u).i x)).comp continuous_subtypeVal)

/-- Extend an automorphism of the hyperplane by the identity on the fixed line. -/
def includePlane : C(General (Hyperplane u), Ray u) where
  toFun g := ⟨(planeSplit u).extend g, MulAction.mem_stabilizer_iff.mpr (fixes (by
    rw [Split.extend_apply, Split.replace, planeSplit_pole, map_zero, sub_zero,
      map_zero, add_zero]))⟩
  continuous_toFun := (planeSplit u).continuous_extend.subtype_mk _

theorem retract_include : (retract u).comp (includePlane u) = ContinuousMap.id _ := by
  refine ContinuousMap.ext fun g ↦ ext fun x ↦ ?_
  change (planeSplit u).p (((planeSplit u).extend g).val ((planeSplit u).i x)) = g.val x
  rw [Split.extend_apply, Split.replace_i, Split.left]

end TopologyByExample.SpecialTwo.General
