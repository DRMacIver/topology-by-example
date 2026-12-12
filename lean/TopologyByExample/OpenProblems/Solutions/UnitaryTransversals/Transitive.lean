/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.IsometryGroups.UnitarySOT
public import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional
public import Mathlib.Analysis.InnerProductSpace.Projection.Reflection
public import Mathlib.Analysis.InnerProductSpace.l2Space

/-!
# Moving a prescribed unit vector

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function
open TopologyByExample.OpenProblems.Solutions.IsometryGroups
namespace TopologyByExample.OpenProblems.Solutions.UnitaryTransversals
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

private theorem exists_perp (hi : ¬ FiniteDimensional ℂ H) (u v : H) :
    ∃ z : H, ‖z‖ = 1 ∧ inner ℂ u z = 0 ∧ inner ℂ v z = 0 := by
  classical
  let F : Finset H := {u,v}
  let K := Submodule.span ℂ (F : Set H)
  have : FiniteDimensional ℂ K := inferInstance
  have hK : K ≠ ⊤ := by
    intro h
    rw [h] at this
    exact hi (FiniteDimensional.of_injective
      (Submodule.topEquiv (R := ℂ) (M := H)).symm.toLinearMap
      (Submodule.topEquiv (R := ℂ) (M := H)).symm.injective)
  obtain ⟨w,hw,hne⟩ := Kᗮ.ne_bot_iff.mp (mt K.orthogonal_eq_bot_iff.mp hK)
  let z := (‖w‖⁻¹ : ℂ) • w
  have hz : z ∈ Kᗮ := Kᗮ.smul_mem _ hw
  exact ⟨z,norm_smul_inv_norm (𝕜 := ℂ) hne,
    hz _ (Submodule.subset_span (by simp [F])),hz _ (Submodule.subset_span (by simp [F]))⟩

private theorem swap_orthogonal {u v : H} (hu : ‖u‖ = 1) (hv : ‖v‖ = 1) (h : inner ℂ u v = 0) :
    ∃ g : UnitarySOT H, g u = v := by
  refine ⟨(ℂ ∙ (u-v))ᗮ.reflection, ?_⟩
  change (ℂ ∙ (u-v))ᗮ.reflection u = v
  rw [Submodule.reflection_orthogonal_apply,Submodule.reflection_singleton_apply]
  have e1 : inner ℂ (u-v) u = 1 := by
    rw [inner_sub_left,inner_self_eq_norm_sq_to_K,hu,inner_eq_zero_symm.mpr h]; norm_num
  have e2 : (‖u-v‖ : ℂ)^2 = 2 := by
    norm_cast
    rw [@norm_sub_sq ℂ, hu,hv,h]; norm_num
  change -(2 • (inner ℂ (u-v) u / (‖u-v‖ : ℂ)^2) • (u-v) - u) = v
  rw [e1,e2,← Nat.cast_smul_eq_nsmul ℂ,smul_smul]
  norm_num

/-- Any unit vector may be carried onto any other by a unitary transformation. -/
theorem unitary_transitive (hi : ¬ FiniteDimensional ℂ H) {u v : H} (hu : ‖u‖ = 1) (hv : ‖v‖ = 1) :
    ∃ g : UnitarySOT H, g u = v := by
  obtain ⟨z,hz,h1,h2⟩ := exists_perp hi u v
  obtain ⟨g,hg⟩ := swap_orthogonal hu hz h1
  obtain ⟨k,hk⟩ := swap_orthogonal hz hv (inner_eq_zero_symm.mp h2)
  exact ⟨k*g,by rw [UnitarySOT.mul_apply,hg,hk]⟩

end TopologyByExample.OpenProblems.Solutions.UnitaryTransversals
