/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlgebraicTopology.AsphericalGroups
public import TopologyByExample.Wip.GroupTheoryBSAsphericalAffine

/-!
# The affine model of `BS(1, 2)` with computable equality

`BS(1, 2)` embeds in the group `BSAspherical.Aff` of maps `x ↦ 2ᵏ x + q` of `ℚ`, whose equality
is decidable by computation: `b` is the translation by one and `s` the doubling
(`BaumslagSolitar12.affHom`, injective by `BaumslagSolitar12.affHom_injective`, since its
composite with the action on `ℚ` is the faithful model `BaumslagSolitar12.model`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupTheory

open BSAspherical

namespace BaumslagSolitar12

/-- The action of an affine map on `ℚ`. -/
def affToPerm : Aff →* Equiv.Perm ℚ where
  toFun a :=
    { toFun := fun x ↦ pow2 a.k * x + a.q
      invFun := fun x ↦ pow2 (-a.k) * (x - a.q)
      left_inv := fun x ↦ by
        have h : pow2 (-a.k) * pow2 a.k = 1 := by rw [← pow2_add, neg_add_cancel, pow2_zero]
        simp only [add_sub_cancel_right, ← mul_assoc, h, one_mul]
      right_inv := fun x ↦ by
        have h : pow2 a.k * pow2 (-a.k) = 1 := by rw [← pow2_add, add_neg_cancel, pow2_zero]
        simp only [← mul_assoc, h, one_mul, sub_add_cancel] }
  map_one' := by
    ext x
    simp [Aff.one_def, pow2_zero]
  map_mul' a b := by
    ext x
    simp only [Aff.mul_def, Equiv.coe_fn_mk, Equiv.Perm.coe_mul, Function.comp_apply, pow2_add]
    ring

/-- The doubling `x ↦ 2x`. -/
def doubling : Aff := ⟨1, 0⟩

theorem doubling_conj : doubling * Aff.translation 1 * doubling⁻¹ = Aff.translation 1 ^ 2 := by
  decide +kernel

/-- The embedding of `BS(1, 2)` in the affine group. -/
def affHom : BaumslagSolitar12 →* Aff := lift (Aff.translation 1) doubling doubling_conj

@[simp] theorem affHom_b : affHom b = Aff.translation 1 := lift_b _ _ _

@[simp] theorem affHom_s : affHom s = doubling := lift_s _ _ _

theorem affToPerm_comp_affHom : affToPerm.comp affHom = model := by
  refine hom_ext ?_ ?_
  · ext x
    simp [affToPerm, Aff.translation, pow2_zero, add_comm]
  · ext x
    simp [affToPerm, doubling, pow2]

/-- **`BS(1, 2)` embeds in the affine group.** -/
theorem affHom_injective : Function.Injective affHom := by
  have h : Function.Injective (affToPerm.comp affHom) := by
    rw [affToPerm_comp_affHom]
    exact model_injective
  exact Function.Injective.of_comp (f := affToPerm) h

end BaumslagSolitar12

end TopologyByExample.GroupTheory
