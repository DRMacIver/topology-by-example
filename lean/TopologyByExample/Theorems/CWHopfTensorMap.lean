/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfMorphism

/-!
# `TopologyByExample.Theorems.CWHopfTensorMap`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CWHopfTensor
section _Consolidated_001

/-!
# Tensor products of augmented graded chains

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient ring varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [ChainCoefficients]

universe u

variable (A B : Chains.{u})

/-- Multiplication by the sign of the degree. -/
def sign : V A.B →ₗ[𝕜] V A.B := extend fun i ↦ (-1 : 𝕜) ^ A.g i • e i

theorem sign_mem {n : ℕ} {x : V A.B} (h : x ∈ G A.g n) :
    sign A x = (-1 : 𝕜) ^ n • x := by
  refine glin h (by simp) (fun x y hx hy ↦ by simp [hx, hy, smul_add])
    (fun r x hx ↦ by rw [map_smul, hx, smul_comm]) (fun i hi ↦ by simp [sign, hi])

@[simp]
theorem sign_e (i : A.B) : sign A (e i) = (-1 : 𝕜) ^ A.g i • e i :=
  sign_mem A (e_mem _ _)

theorem sign_d (x : V A.B) : sign A (A.d x) = -A.d (sign A x) := by
  induction x using lin with
  | zero => simp only [map_zero, neg_zero]
  | add a b ha hb => simp only [map_add, ha, hb, neg_add_rev, add_comm]
  | smul r a ha => simp only [map_smul, ha, smul_neg]
  | basis i =>
    rw [sign_e, map_smul]
    by_cases hi : A.g i = 0
    · simp only [A.dz i hi, map_zero, smul_zero, neg_zero]
    rw [sign_mem A (A.dg i)]
    obtain ⟨m, hm⟩ : ∃ m, A.g i = m + 1 := ⟨A.g i - 1, by omega⟩
    simp only [hm, add_tsub_cancel_right, pow_succ, mul_neg, mul_one, neg_smul, neg_neg]

/-- Degree of an elementary tensor. -/
def tensorDegree (p : A.B × B.B) := A.g p.1 + B.g p.2

/-- Tensor differential in the product basis. -/
def tensorDifferential : V (A.B × B.B) →ₗ[𝕜] V (A.B × B.B) :=
  extend fun p ↦ tens (A.d (e p.1)) (e p.2) + tens (sign A (e p.1)) (B.d (e p.2))

private theorem diff_tens (x : V A.B) (y : V B.B) :
    tensorDifferential A B (tens x y) = tens (A.d x) y + tens (sign A x) (B.d y) := by
  induction x using lin with
  | zero => simp only [map_zero, LinearMap.zero_apply, add_zero]
  | add x x' hx hx' => simp [hx, hx', add_add_add_comm]
  | smul r x hx => simp [hx, smul_add]
  | basis i =>
    induction y using lin with
    | zero => simp
    | add y y' hy hy' => simp [hy, hy', add_add_add_comm]
    | smul r y hy => simp [hy, smul_add]
    | basis j => simp only [tensorDifferential, sign_e, map_smul, LinearMap.smul_apply, tens_e,
        extend_e]

private theorem aug_deg (x : V A.B) (y : V B.B) :
    aug (tensorDegree A B) (tens x y) = aug A.g x * aug B.g y := by
  induction x using lin with
  | zero => simp only [map_zero, LinearMap.zero_apply, zero_mul]
  | add x x' hx hx' => simp only [map_add, LinearMap.add_apply, hx, hx', add_mul]
  | smul r x hx => simp only [map_smul, LinearMap.smul_apply, hx, smul_eq_mul, mul_assoc]
  | basis i =>
    induction y using lin with
    | zero => simp only [map_zero, aug_e, mul_zero]
    | add y y' hy hy' => simp only [map_add, hy, aug_e, ite_mul, one_mul, zero_mul, hy', mul_add]
    | smul r y hy => simp only [map_smul, hy, aug_e, ite_mul, one_mul, zero_mul, smul_eq_mul,
        mul_ite, mul_zero, mul_left_comm]
    | basis j => simp only [tens_e, aug_e, tensorDegree, Nat.add_eq_zero_iff, mul_ite, mul_one,
        mul_zero, ← ite_and, and_comm]

private theorem mem_deg {n m : ℕ} {x : V A.B} {y : V B.B}
    (hx : x ∈ G A.g n) (hy : y ∈ G B.g m) : tens x y ∈ G (tensorDegree A B) (n + m) := by
  refine glin hx (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) (fun i hi ↦ ?_)
  · simp only [map_add, LinearMap.add_apply]
    exact Submodule.add_mem _ ha hb
  · simp only [map_smul, LinearMap.smul_apply]
    exact Submodule.smul_mem _ r ha
  refine glin hy (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) (fun j hj ↦ ?_)
  · rw [map_add]
    exact Submodule.add_mem _ ha hb
  · rw [map_smul]
    exact Submodule.smul_mem _ r ha
  rw [tens_e, ← hi, ← hj]
  exact e_mem (tensorDegree A B) (i, j)

/-- Tensor product with the graded Leibniz differential. -/
abbrev tensor : Chains.{u} where
  B := A.B × B.B
  g := tensorDegree A B
  d := tensorDifferential A B
  dg := by
    rintro ⟨i, j⟩
    rw [← tens_e, diff_tens, sign_e]
    apply Submodule.add_mem
    · by_cases hi : A.g i = 0
      · simp [A.dz i hi]
      rw [show tensorDegree A B (i,j) - 1 = A.g i - 1 + B.g j by simp only [tensorDegree]; omega]
      exact mem_deg A B (A.dg i) (e_mem _ _)
    · by_cases hj : B.g j = 0
      · simp [B.dz j hj]
      rw [show tensorDegree A B (i,j) - 1 = A.g i + (B.g j - 1) by simp only [tensorDegree]; omega]
      exact mem_deg A B (Submodule.smul_mem _ _ (e_mem _ _)) (B.dg j)
  dz := by
    rintro ⟨i, j⟩ h
    obtain ⟨hi, hj⟩ := Nat.add_eq_zero_iff.mp h
    rw [← tens_e, diff_tens, A.dz i hi, B.dz j hj]
    simp
  dd := by
    intro x
    induction x using lin with
    | zero => simp only [map_zero]
    | add _ _ ha hb => simp only [map_add, ha, hb, add_zero]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, diff_tens, map_add, diff_tens, diff_tens, A.dd, B.dd, sign_d]
      simp
  ad := by
    intro x
    induction x using lin with
    | zero => simp only [map_zero]
    | add _ _ ha hb => simp only [map_add, ha, hb, add_zero]
    | smul _ _ ha => simp only [map_smul, ha, smul_eq_mul, mul_zero]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, diff_tens, map_add, aug_deg, aug_deg, A.ad, B.ad]
      simp only [aug_e, mul_ite, mul_one, mul_zero, ite_self, sign_e, map_smul, smul_eq_mul,
          add_zero]

theorem d_tens (x : V A.B) (y : V B.B) :
    (tensor A B).d (tens x y) = tens (A.d x) y + tens (sign A x) (B.d y) :=
  diff_tens A B x y

theorem aug_tens (x : V A.B) (y : V B.B) :
    aug (tensor A B).g (tens x y) = aug A.g x * aug B.g y := aug_deg A B x y

theorem tens_mem {n m : ℕ} {x : V A.B} {y : V B.B}
    (hx : x ∈ G A.g n) (hy : y ∈ G B.g m) : tens x y ∈ G (tensor A B).g (n + m) :=
  mem_deg A B hx hy

end TopologyByExample.CWComplexes.Hopf

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CWHopfTensorMap
section _Consolidated_002

/-!
# Tensor products of chain maps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient ring varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [ChainCoefficients]

universe u

variable {A B C D : Chains.{u}} (f : Morphism A B) (g : Morphism C D)

theorem Morphism.sign_app (x : V A.B) : sign B (f.app x) = f.app (sign A x) := by
  induction x using lin with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | smul r a ha => simp only [map_smul, ha]
  | basis i => rw [sign_mem B (f.g (e_mem _ _)), sign_e, map_smul]

/-- Tensor product of the two underlying linear maps. -/
def tmapLinear : V (A.B × C.B) →ₗ[𝕜] V (B.B × D.B) :=
  extend fun p ↦ tens (f.app (e p.1)) (g.app (e p.2))

private theorem map_tens (x : V A.B) (y : V C.B) :
    tmapLinear f g (tens x y) = tens (f.app x) (g.app y) := by
  induction x using lin with
  | zero => simp only [map_zero, LinearMap.zero_apply]
  | add a b ha hb => simp only [map_add, LinearMap.add_apply, ha, hb]
  | smul r a ha => simp only [map_smul, LinearMap.smul_apply, ha]
  | basis i =>
    induction y using lin with
    | zero => simp only [map_zero]
    | add a b ha hb => simp only [map_add, ha, hb]
    | smul r a ha => simp only [map_smul, ha]
    | basis j => simp only [tmapLinear, tens_e, extend_e]

/-- Tensor product of two augmented chain maps. -/
def tmap : Morphism (tensor A C) (tensor B D) where
  app := tmapLinear f g
  d := by
    intro z
    induction z using lin with
    | zero => simp only [map_zero]
    | add a b ha hb => simp only [map_add, ha, hb]
    | smul r a ha => simp only [map_smul, ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, map_tens, d_tens, d_tens, map_add, map_tens, map_tens,
        f.d, g.d, f.sign_app]
  g := by
    intro n x hx
    refine glin hx (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) (fun p hp ↦ ?_)
    · rw [map_add]
      exact Submodule.add_mem _ ha hb
    · rw [map_smul]
      exact Submodule.smul_mem _ r ha
    obtain ⟨i, j⟩ := p
    rw [← hp, ← tens_e, map_tens]
    exact tens_mem B D (f.g (e_mem _ _)) (g.g (e_mem _ _))
  a := by
    intro z
    induction z using lin with
    | zero => simp only [map_zero]
    | add a b ha hb => simp only [map_add, ha, hb]
    | smul r a ha => simp only [map_smul, ha, smul_eq_mul]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, map_tens, aug_tens, aug_tens, f.a, g.a]

@[simp]
theorem tmap_tens (x : V A.B) (y : V C.B) :
    (tmap f g).app (tens x y) = tens (f.app x) (g.app y) :=
  map_tens f g x y

end TopologyByExample.CWComplexes.Hopf

end
end _Consolidated_002
