/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompactLiftInvolution
public import TopologyByExample.Spaces.CWManifoldBase
import TopologyByExample.Spaces.CWManifoldLandmarks
import Mathlib.Analysis.Normed.Module.Normalize

/-!
# Lifting the diagonal minus one in powers of the quaternionic sphere

The quaternion units i and j square to their commutator, which is minus one.
All unit quaternions have square roots. Except at minus one the normalized
bisector of one and the given quaternion is a square root.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Metric
open scoped Quaternion commutatorElement

namespace TopologyByExample.OpenProblems.Resolved.MinimalRetracts

private noncomputable def axisI : ThreeSphere :=
  ⟨⟨0, 1, 0, 0⟩, by
    rw [mem_sphere_zero_iff_norm, norm_eq_sqrt_real_inner, Quaternion.inner_self,
      Quaternion.normSq_def']
    norm_num⟩

private noncomputable def axisJ : ThreeSphere :=
  ⟨⟨0, 0, 1, 0⟩, by
    rw [mem_sphere_zero_iff_norm, norm_eq_sqrt_real_inner, Quaternion.inner_self,
      Quaternion.normSq_def']
    norm_num⟩

private theorem axisI_sq : axisI ^ 2 = -1 := by
  rw [sq]
  apply Subtype.ext
  change (axisI : ℍ) * (axisI : ℍ) = -1
  apply Quaternion.ext <;> norm_num [axisI]

private theorem axisJ_sq : axisJ ^ 2 = -1 := by
  rw [sq]
  apply Subtype.ext
  change (axisJ : ℍ) * (axisJ : ℍ) = -1
  apply Quaternion.ext <;> norm_num [axisJ]

private theorem axes : ⁅axisI, axisJ⁆ = -1 := by
  rw [commutatorElement_def, mul_inv_eq_iff_eq_mul, mul_inv_eq_iff_eq_mul]
  apply Subtype.ext
  change (axisI : ℍ) * (axisJ : ℍ) = -1 * (axisJ : ℍ) * (axisI : ℍ)
  apply Quaternion.ext <;> norm_num [axisI, axisJ]

private theorem square_root (x : ThreeSphere) : ∃ y : ThreeSphere, y ^ 2 = x := by
  by_cases hx : x = -1
  · exact ⟨axisI, axisI_sq.trans hx.symm⟩
  have h : 1 + (x : ℍ) ≠ 0 := fun h ↦ hx (Subtype.ext (eq_neg_of_add_eq_zero_right h))
  let y : ThreeSphere := ⟨NormedSpace.normalize (1 + (x : ℍ)),
    mem_sphere_zero_iff_norm.mpr (NormedSpace.norm_normalize h)⟩
  have he : (x : ℍ) * star (y : ℍ) = (y : ℍ) := by
    change (x : ℍ) * star (NormedSpace.normalize (1 + (x : ℍ))) =
      NormedSpace.normalize (1 + (x : ℍ))
    rw [NormedSpace.normalize, Quaternion.star_smul, mul_smul_comm, star_add, star_one,
      mul_add, mul_one, Quaternion.self_mul_star, Quaternion.normSq_eq_norm_mul_self,
      norm_eq_of_mem_sphere x, one_mul, Quaternion.coe_one, add_comm (x : ℍ)]
  refine ⟨y, ?_⟩
  rw [sq]
  apply Subtype.ext
  change (y : ℍ) * (y : ℍ) = (x : ℍ)
  calc
    _ = ((x : ℍ) * star (y : ℍ)) * (y : ℍ) := congrArg (· * (y : ℍ)) he.symm
    _ = (x : ℍ) := by
      rw [mul_assoc, Quaternion.star_mul_self, Quaternion.normSq_eq_norm_mul_self,
        norm_eq_of_mem_sphere y, one_mul, Quaternion.coe_one, mul_one]

/-- A compact group mapping onto a power of the quaternionic sphere
has a central involution above the constant minus one tuple. -/
public theorem central_minus_one {K I : Type} [Group K] [TopologicalSpace K]
    [IsTopologicalGroup K] [CompactSpace K] [T2Space K] (p : K →* (I → ThreeSphere))
    (hp : Continuous p) (hs : Function.Surjective p) :
    ∃ c : K, p c = (fun _ ↦ -1) ∧ c ^ 2 = 1 ∧ ∀ g : K, Commute g c := by
  have : ConnectedSpace ThreeSphere := CWManifolds.threeSphere_connectedSpace
  refine compact_lift_involution p hp hs ?_
    (a := fun _ ↦ axisI) (b := fun _ ↦ axisJ) ?_ ?_ ?_ ?_
  · intro x
    choose y hy using fun i ↦ square_root (x i)
    exact ⟨y, funext hy⟩
  · exact funext fun _ ↦ axisI_sq
  · exact funext fun _ ↦ axisJ_sq
  · exact funext fun _ ↦ axes
  · intro x
    change x * (fun _ ↦ (-1 : ThreeSphere)) = (fun _ ↦ (-1 : ThreeSphere)) * x
    funext i
    apply Subtype.ext
    change (x i : ℍ) * -1 = -1 * (x i : ℍ)
    rw [mul_neg_one, neg_one_mul]

end TopologyByExample.OpenProblems.Resolved.MinimalRetracts
