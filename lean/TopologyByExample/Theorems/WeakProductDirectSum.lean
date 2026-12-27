/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductBasic
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# Weak products of topological groups

Translate the chosen values to the identity and take the subgroup
of tuples which are the identity off a finite set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} {X : I → Type} [∀ i, Group (X i)]

variable (X) in
/-- The subgroup of finitely supported tuples. -/
def finiteGroup : Subgroup (∀ i, X i) where
  carrier := locus (fun _ ↦ 1)
  one_mem' := Set.finite_empty.subset fun _ h ↦ (h rfl).elim
  mul_mem' := by
    intro x y hx hy
    refine ((supp_finite (b := fun _ ↦ 1) ⟨x, hx⟩).union
      (supp_finite (b := fun _ ↦ 1) ⟨y, hy⟩)).subset ?_
    intro i hi
    by_cases h : x i = 1
    · exact Or.inr fun he ↦ hi (show x i * y i = 1 by rw [h, one_mul]; exact he)
    exact Or.inl h
  inv_mem' := by
    intro x hx
    refine (supp_finite (b := fun _ ↦ 1) ⟨x, hx⟩).subset ?_
    intro i hi h
    exact hi (show (x i)⁻¹ = 1 by rw [show x i = 1 from h, inv_one])

variable [∀ i, TopologicalSpace (X i)] [∀ i, IsTopologicalGroup (X i)]

/-- Translate all base values to the identity. -/
def shift (b : ∀ i, X i) : Space b ≃ₜ ↥(finiteGroup X) where
  toFun x := ⟨fun i ↦ (b i)⁻¹ * x.val i,
    (supp_finite x).subset fun i hi he ↦ hi ((congrArg ((b i)⁻¹ * ·) he).trans (inv_mul_cancel _))⟩
  invFun y := ⟨fun i ↦ b i * y.val i, (supp_finite (b := fun _ ↦ 1) y).subset
    fun i hi he ↦ hi ((congrArg (b i * ·) he).trans (mul_one _))⟩
  left_inv _ := Subtype.ext (funext fun _ ↦ mul_inv_cancel_left _ _)
  right_inv _ := Subtype.ext (funext fun _ ↦ inv_mul_cancel_left _ _)
  continuous_toFun := (continuous_pi fun i ↦ continuous_const.mul
    (continuous_coord (b := b) i)).subtype_mk _
  continuous_invFun := (continuous_pi fun i ↦ continuous_const.mul
    ((continuous_apply i).comp continuous_subtypeVal)).subtype_mk _

theorem groupable (b : ∀ i, X i) : AdmitsTopologicalGroupStructure (Space b) :=
  (Homeomorph.admitsTopologicalGroupStructure_iff (shift b)).mpr
    ⟨inferInstance, inferInstance⟩

end TopologyByExample.WeakProduct
