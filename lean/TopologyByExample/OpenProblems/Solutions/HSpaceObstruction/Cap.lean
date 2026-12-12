/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Comparison

/-!
# Cap operations from scalar cocycles

Given a cocycle on the base, we lift its pullbacks to natural chain operators.
Projection onto the required parity is sufficient for the signs in the product
formula. In characteristic two the parity involution itself is the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y Z : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z]

variable {A B A' B' : Type} [TopologicalSpace A] [TopologicalSpace B]
  [TopologicalSpace A'] [TopologicalSpace B'] {j : Target}

/-- A natural cap operator with boundary sign `s` and scalar part `a`. -/
structure Cap (a : Total K X →ₗ[K] K) (s : K) where
  /-- The operator on chains of a space over the base. -/
  app : ∀ {A : Type} [TopologicalSpace A], C(A, X) → Total K A →ₗ[K] Total K A
  /-- Naturality of the operator. -/
  nat : ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    (f : C(A, X)) (p : C(B, A)) (x : Total K B),
    app f (push p x) = push p (app (f.comp p) x)
  /-- Differential sign. -/
  boundary : ∀ {A : Type} [TopologicalSpace A] (f : C(A, X)) (x : Total K A),
    bd (app f x) = s • app f (bd x)
  /-- Parity sign. -/
  sign : ∀ {A : Type} [TopologicalSpace A] (f : C(A, X)) (x : Total K A),
    parity (app f x) = s • app f (parity x)
  /-- The prescribed scalar cocycle. -/
  augmentation : ∀ {A : Type} [TopologicalSpace A] (f : C(A, X)) (x : Total K A),
    aug (app f x) = a (push f x)

private theorem parity_of_two (h : (2 : K) = 0) (x : Total K A) : parity x = x := by
  have he : (-1 : K) = 1 := neg_eq_iff_add_eq_zero.mpr (by rw [one_add_one_eq_two, h])
  induction x using total_induction with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | smul r a ha => simp [ha]
  | single n f => simp [he]

/-- Lift a homogeneous cocycle to a cap operation of the same parity. -/
theorem exists_cap (a : Total K X →ₗ[K] K) (ha : ∀ x, a (bd x) = 0)
    (k : ℕ) (hp : ∀ x, a (parity x) = (-1 : K) ^ k * a x) (e : X) :
    Nonempty (Cap a ((-1 : K) ^ k)) := by
  let s : K := (-1 : K) ^ k
  have hs : s * s = 1 := by simp [s, ← mul_pow]
  let u : Total K X →ₗ[K] Total K X →ₗ[K] K := a.smulRight aug
  have hu (x y : Total K X) : diff u x y = 0 := by
    simp [diff_apply, u, ha]
  obtain ⟨T, hd, ht⟩ := chain_op .left s u hu
  let z : Total K X := gen (ContinuousMap.const (Delta 0) e)
  let i := ContinuousMap.id X
  let D {A : Type} [TopologicalSpace A] (f : C(A, X)) : Total K A →ₗ[K] Total K A :=
    (T.app f i).flip z
  have dn {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (f : C(A, X))
      (p : C(B, A)) (x : Total K B) : D f (push p x) = push p (D (f.comp p) x) := by
    have h := T.nat f i p (ContinuousMap.id X) x z
    rw [push_id, ContinuousMap.comp_id] at h
    exact h
  have dd {A : Type} [TopologicalSpace A] (f : C(A, X)) (x : Total K A) :
      bd (D f x) = s • D f (bd x) := by
    change bd (T.app f i x z) = s • T.app f i (bd x) z
    rw [hd, diff_apply, show bd z = 0 by simp [z], map_zero, add_zero]
  have da {A : Type} [TopologicalSpace A] (f : C(A, X)) (x : Total K A) :
      aug (D f x) = a (push f x) := by
    change aug (T.app f i x z) = _
    rw [ht]
    simp [u, z]
  by_cases h : (2 : K) = 0
  · refine ⟨D, dn, dd, ?_, da⟩
    intro A _ f x
    have he : (-1 : K) = 1 := neg_eq_iff_add_eq_zero.mpr (by rw [one_add_one_eq_two, h])
    simp [parity_of_two h, he]
  let E {A : Type} [TopologicalSpace A] (f : C(A, X)) : Total K A →ₗ[K] Total K A :=
    (2 : K)⁻¹ • (D f + s • parity.comp ((D f).comp parity))
  have he {A : Type} [TopologicalSpace A] (f : C(A, X)) (x : Total K A) :
      E f x = (2 : K)⁻¹ • (D f x + s • parity (D f (parity x))) := rfl
  refine ⟨E, ?_, ?_, ?_, ?_⟩
  · intro A B _ _ f p x
    simp only [he, dn, parity_push, map_smul, map_add]
  · intro A _ f x
    simp only [he, map_smul, map_add, dd, parity_bd, map_neg]
    rw [show (-1 : K) ^ k = s from rfl, smul_comm s (2 : K)⁻¹, smul_add s]
    congr 2
    rw [← neg_neg (bd (parity _)), ← parity_bd, dd, map_smul]
    simp only [smul_neg]
  · intro A _ f x
    rw [he, he, map_smul, map_add, map_smul, parity_parity, parity_parity,
      show (-1 : K) ^ k = s from rfl, smul_comm s (2 : K)⁻¹, smul_add s,
      smul_smul s s, hs, one_smul, add_comm]
  · intro A _ f x
    rw [he, map_smul, map_add, map_smul, aug_parity, da, da, ← parity_push, hp,
      show (-1 : K) ^ k = s from rfl, smul_eq_mul, smul_eq_mul, ← mul_assoc s,
      hs, one_mul, ← two_mul, inv_mul_cancel_left₀ h]

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction
