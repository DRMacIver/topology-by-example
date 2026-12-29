/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.GraphBoundary
public import TopologyByExample.Theorems.Kunneth

/-!
# Coordinate projections in the integral product formula

Fixing one basis vector of the second factor gives a copy of a homology
group of the first factor inside the homology of the product. Projection
onto this summand takes a cross product with that vector back to the
original class, and kills products with the other vectors in its degree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ContinuousMap

namespace TopologyByExample.CWOctagon

open Kunneth

variable {X Y Z W : Type} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z] [TopologicalSpace W]

/-- Cross with a fixed class on the right. -/
def along (X : Type) [TopologicalSpace X] (i : ℕ) {j : ℕ} (y : H Y j) :
    H X i →ₗ[ℤ] H (X × Y) (i + j) where
  toFun x := cross X Y i j x y
  map_add' x z := by rw [map_add, LinearMap.add_apply]
  map_smul' n x := by
    let f : H X i →+ H (X × Y) (i + j) :=
      { toFun := fun z ↦ cross X Y i j z y
        map_zero' := by rw [map_zero, LinearMap.zero_apply]
        map_add' := fun a b ↦ by rw [map_add, LinearMap.add_apply] }
    have h := map_zsmul f n x
    rw [← Int.cast_smul_eq_zsmul ℤ, ← Int.cast_smul_eq_zsmul ℤ, Int.cast_id] at h
    exact h

theorem along_apply (i : ℕ) {j : ℕ} (y : H Y j) (x : H X i) :
    along X i y x = cross X Y i j x y := rfl

theorem along_natural (f : C(X, Z)) (g : C(Y, W)) (i : ℕ) {j : ℕ} (y : H Y j) (x : H X i) :
    hmap (f.prodMap g) (i + j) (along X i y x) = along Z i (hmap g j y) (hmap f i x) :=
  cross_natural f g i j x y

theorem along_add (i : ℕ) {j : ℕ} (y z : H Y j) (x : H X i) :
    along X i (y + z) x = along X i y x + along X i z x := map_add (cross X Y i j x) y z

theorem along_sub (i : ℕ) {j : ℕ} (y z : H Y j) (x : H X i) :
    along X i (y - z) x = along X i y x - along X i z x := map_sub (cross X Y i j x) y z

variable {ι κ : ℕ → Type} (b : ∀ i, Module.Basis (ι i) ℤ (H X i))
  (c : ∀ j, Module.Basis (κ j) ℤ (H Y j))

include b c in
theorem product_free (n : ℕ) : Module.Free ℤ (H (X × Y) n) :=
  Module.Free.of_basis (Kunneth.basis b c n)

/-- Extend a family of values on a basis linearly. -/
def extendBasis {R M N J : Type} [CommRing R] [AddCommGroup M] [AddCommGroup N]
    [Module R M] [Module R N] (u : Module.Basis J R M) (v : J → N) : M →ₗ[R] N :=
  u.constr R v

theorem extendBasis_apply {R M N J : Type} [CommRing R] [AddCommGroup M] [AddCommGroup N]
    [Module R M] [Module R N] (u : Module.Basis J R M) (v : J → N) (j : J) :
    extendBasis u v (u j) = v j := u.constr_basis R v j

/-- The projection onto a single row of the Künneth basis. -/
def row (i j : ℕ) (t : κ j) : H (X × Y) (i + j) →ₗ[ℤ] H X i := by
  classical
  exact extendBasis (Kunneth.basis b c (i + j)) fun u ↦
    if hi : u.1.val.1 = i then
      if hj : u.1.val.2 = j then
        if (hj ▸ u.2.2 : κ j) = t then b i (hi ▸ u.2.1) else 0
      else 0
    else 0

theorem row_basis (i j : ℕ) (t : κ j) (s : ι i) (k : κ j) [DecidableEq (κ j)] :
    row b c i j t (along X i (c j k) (b i s)) = if k = t then b i s else 0 := by
  classical
  rw [along_apply, ← Kunneth.basis_apply b c, row, extendBasis_apply]
  by_cases h : k = t <;> simp [h]

theorem row_same (i j : ℕ) (t : κ j) (x : H X i) :
    row b c i j t (along X i (c j t) x) = x := by
  classical
  have he : (row b c i j t).comp (along X i (c j t)) = LinearMap.id := by
    apply (b i).ext
    intro s
    rw [LinearMap.comp_apply, row_basis, ite_eq_left rfl, LinearMap.id_apply]
  exact LinearMap.congr_fun he x

theorem row_other (i j : ℕ) (t k : κ j) (h : k ≠ t) (x : H X i) :
    row b c i j t (along X i (c j k) x) = 0 := by
  classical
  have he : (row b c i j t).comp (along X i (c j k)) = 0 := by
    apply (b i).ext
    intro s
    rw [LinearMap.comp_apply, row_basis, ite_eq_right h, LinearMap.zero_apply]
  exact LinearMap.congr_fun he x

include b in
theorem along_injective (i j : ℕ) (t : κ j) : Injective (along X i (c j t)) :=
  Function.LeftInverse.injective (row_same b c i j t)

end TopologyByExample.CWOctagon
