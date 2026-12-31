/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Pages
public import TopologyByExample.Spaces.Octagon.Saturation

/-!
# Free integral homology of the surface and the spines

The orientation on the surface and the complementary decomposition in
degree one supply the free modules used in the integral product formula.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ContinuousMap

namespace TopologyByExample.CWOctagon

attribute [local instance high] Prod.instModule

namespace Generator

variable {M : Type} [AddCommGroup M] [m : Module ℤ M] {x : M}

/-- Identify a cyclic group with the integers using the specified generator. -/
def equiv (h : Generator x) : ℤ ≃ₗ[ℤ] M :=
  LinearEquiv.ofBijective (LinearMap.toSpanSingleton ℤ M x) (by
    have he : ⇑(LinearMap.toSpanSingleton ℤ M x) = fun n : ℤ ↦ n • x :=
      funext fun n ↦ int_smul_eq_zsmul m n x
    rw [he]
    exact h)

theorem equiv_apply (h : Generator x) (n : ℤ) : h.equiv n = n • x :=
  int_smul_eq_zsmul m n x

/-- The singleton basis given by the specified generator. -/
def basis (h : Generator x) : Module.Basis Unit ℤ M :=
  (Module.Basis.singleton Unit ℤ).map h.equiv

@[simp] theorem basis_apply (h : Generator x) (s : Unit) : h.basis s = x := by
  rw [basis, Module.Basis.map_apply, Module.Basis.singleton_apply, equiv_apply, one_zsmul]

theorem free (h : Generator x) : Module.Free ℤ M := Module.Free.of_equiv h.equiv

end Generator

theorem free_zero (X : Type) [TopologicalSpace X] [PathConnectedSpace X] :
    Module.Free ℤ (H X 0) := (point_generator X).free

theorem Core.free (b : Bool) (n : ℕ) : Module.Free ℤ (H (Core b) n) := by
  match n with
  | 0 => exact free_zero _
  | 1 => exact Module.Free.of_equiv (coreCoordinates b).symm
  | n + 2 =>
    have := core_vanish b n
    infer_instance

theorem Core.finite_one (b : Bool) : Module.Finite ℤ (H (Core b) 1) :=
  Module.Finite.equiv (coreCoordinates b).symm

theorem Surface.free (n : ℕ) : Module.Free ℤ (H Surface n) := by
  match n with
  | 0 => exact free_zero _
  | 1 =>
    have := Core.free false 1
    have := Core.free true 1
    exact Module.Free.of_equiv split.symm
  | 2 => exact orientation_generator.free
  | n + 3 =>
    have := vanish n
    infer_instance

theorem Surface.finite_one : Module.Finite ℤ (H Surface 1) := by
  have := Core.finite_one false
  have := Core.finite_one true
  exact Module.Finite.equiv split.symm

theorem project_surjective (b : Bool) : Surjective (project b) := by
  cases b
  · intro x
    obtain ⟨z, hz⟩ := split.surjective (x, 0)
    exact ⟨z, congrArg Prod.fst hz⟩
  intro y
  obtain ⟨z, hz⟩ := split.surjective (0, y)
  exact ⟨z, congrArg Prod.snd hz⟩

theorem project_vanish (z : H Surface 1) (hl : project false z = 0) (hr : project true z = 0) :
    z = 0 := by
  apply split.injective
  rw [split_apply, hl, hr, map_zero]
  rfl

theorem project_span (z : H Surface 1) :
    ∃ x y, x + y = z ∧ project false x = 0 ∧ project true y = 0 := by
  obtain ⟨x, hx⟩ := split.surjective (0, project true z)
  obtain ⟨y, hy⟩ := split.surjective (project false z, 0)
  refine ⟨x, y, split.injective ?_, congrArg Prod.fst hx, congrArg Prod.snd hy⟩
  rw [map_add, hx, hy, split_apply, Prod.mk_add_mk, zero_add, add_zero]

end TopologyByExample.CWOctagon
