/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Factor
public import Mathlib.LinearAlgebra.BilinearMap
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.BigOperators.Intervals

/-!
# Dual actions with arbitrary coefficients

Precomposition with an inverse gives the dual action. Its fixed
vectors are invariant linear maps. On a cyclic norm this change
of direction just permutes the terms of the sum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open Finset

variable {G H A B C : Type} [Group G] [Group H] [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]

/-- The action on maps out of a representation. -/
def contra (a : Rep G A) (B : Type) [AddCommGroup B] : Rep G (A →ₗ[ℤ] B) where
  toFun g := LinearMap.lcomp ℤ B (a g⁻¹)
  map_one' := by
    apply LinearMap.ext
    intro f
    apply LinearMap.ext
    intro x
    rw [LinearMap.lcomp_apply, inv_one, act_one]
    rfl
  map_mul' g h := by
    apply LinearMap.ext
    intro f
    apply LinearMap.ext
    intro x
    rw [mul_apply_eq_comp, LinearMap.lcomp_apply, LinearMap.lcomp_apply,
      LinearMap.lcomp_apply, mul_inv_rev, act_mul]

theorem contra_apply (a : Rep G A) (g) (f : A →ₗ[ℤ] B) (x) :
    contra a B g f x = f (a g⁻¹ x) := rfl

/-- Apply a linear map in the target. -/
def post (A : Type) [AddCommGroup A] (f : B →ₗ[ℤ] C) :
    (A →ₗ[ℤ] B) →ₗ[ℤ] (A →ₗ[ℤ] C) := LinearMap.llcomp ℤ A B C f

theorem post_apply (p : B →ₗ[ℤ] C) (f : A →ₗ[ℤ] B) (x) : post A p f x = p (f x) := rfl

theorem post_equivariant (a : Rep G A) (p : B →ₗ[ℤ] C) :
    Equivariant (contra a B) (contra a C) (post A p) := fun _ _ ↦ rfl

theorem post_surjective [Module.Free ℤ A] {p : B →ₗ[ℤ] C} (h : Function.Surjective p) :
    Function.Surjective (post A p) :=
  fun f ↦ Module.projective_lifting_property p f h

theorem NoCoinvariants.contra {a : Rep G A} (h : NoCoinvariants a) (B : Type) [AddCommGroup B] :
    NoFixed (Twisted.contra a B) := by
  intro f hf
  apply LinearMap.ext
  intro x
  apply h f _ x
  intro g y
  have he := DFunLike.congr_fun (hf g⁻¹) y
  rw [contra_apply, inv_inv] at he
  exact he

theorem Independent.contra {p : H →* G} {a : Rep G A} (h : Independent p a)
    (B : Type) [AddCommGroup B] : Independent p (Twisted.contra a B) := by
  intro k hk g
  obtain ⟨u, hu, he⟩ := h k hk g⁻¹
  refine ⟨u⁻¹, hu.inv_left, LinearMap.ext fun f ↦ LinearMap.ext fun x ↦ ?_⟩
  rw [contra_apply, contra_apply, map_inv p, inv_inv, he]

theorem norm_inv (a : Rep G A) {g : G} {n : ℕ} (h : g ^ n = 1) (x) :
    norm a g⁻¹ n x = norm a g n x := by
  cases n with
  | zero => simp [norm_apply]
  | succ n =>
    rw [norm_apply, norm_apply, sum_range_succ', sum_range_succ', pow_zero, pow_zero]
    apply congrArg (· + a 1 x)
    refine Eq.trans ?_ (sum_range_reflect (fun i ↦ a (g ^ (i + 1)) x) n)
    apply sum_congr rfl
    intro i hi
    have he : (g⁻¹) ^ (i + 1) = g ^ (n - 1 - i + 1) := by
      rw [inv_pow]
      symm
      apply eq_inv_of_mul_eq_one_left
      rw [← pow_add, show n - 1 - i + 1 + (i + 1) = n + 1 by
        have := mem_range.mp hi
        omega, h]
    rw [he]

theorem norm_contra (a : Rep G A) {g : G} {n : ℕ} (h : g ^ n = 1)
    (f : A →ₗ[ℤ] B) (x) : norm (contra a B) g n f x = f (norm a g n x) := by
  rw [← norm_inv a h, norm_apply, norm_apply, LinearMap.sum_apply, map_sum]
  simp only [contra_apply, inv_pow]

end TopologyByExample.TriangleGroups.Dual.Twisted
