/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfTensorMap

/-!
# Graded interchange of the two middle factors

Interchanging a degree `n` and a degree `m` factor multiplies the tensor by
`(-1)^(n*m)`. Lowering either degree by one changes this coefficient by the
sign of the other factor, so the interchange is a chain map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

variable (A B : Chains.{u})

theorem sign_tens (x : V A.B) (y : V B.B) :
    sign (tensor A B) (tens x y) = tens (sign A x) (sign B y) := by
  induction x using lin with
  | zero => simp
  | add x x' hx hx' => simp [hx, hx']
  | smul r x hx => simp [hx]
  | basis i =>
    induction y using lin with
    | zero => simp
    | add y y' hy hy' => simp [hy, hy']
    | smul r y hy => simp [hy]
    | basis j =>
      rw [sign_mem (tensor A B) (tens_mem A B (e_mem _ _) (e_mem _ _)), sign_e, sign_e]
      rw [pow_add, mul_smul]
      simp only [map_smul, LinearMap.smul_apply]
      exact smul_comm _ _ _

theorem sign_grading {n : ℕ} {x : V A.B} (hx : x ∈ G A.g n) : sign A x ∈ G A.g n := by
  rw [sign_mem A hx]
  exact Submodule.smul_mem _ _ hx

/-- The graded interchange on the product basis. -/
def braidLinear : V ((A.B × A.B) × B.B × B.B) →ₗ[𝕜] V ((A.B × B.B) × A.B × B.B) :=
  extend fun p ↦ (-1 : 𝕜) ^ (A.g p.1.2 * B.g p.2.1) • e ((p.1.1, p.2.1), p.1.2, p.2.2)

private theorem interchange {n m : ℕ} {x : V A.B} {y : V B.B}
    (hx : x ∈ G A.g n) (hy : y ∈ G B.g m) (a : V A.B) (b : V B.B) :
    braidLinear A B (tens (tens a x) (tens y b)) =
      (-1 : 𝕜) ^ (n * m) • tens (tens a y) (tens x b) := by
  refine glin hx (by simp) (fun u v hu hv ↦ by simp [hu, hv, smul_add])
    (fun r u hu ↦ by
      simp only [map_smul, LinearMap.smul_apply, hu]
      exact smul_comm _ _ _) (fun i hi ↦ ?_)
  refine glin hy (by simp) (fun u v hu hv ↦ by simp [hu, hv, smul_add])
    (fun r u hu ↦ by
      simp only [map_smul, LinearMap.smul_apply, hu]
      exact smul_comm _ _ _) (fun j hj ↦ ?_)
  induction a using lin with
  | zero => simp
  | add _ _ ha hb => simp only [map_add, LinearMap.add_apply, ha, hb, smul_add]
  | smul _ _ ha => simp only [map_smul, LinearMap.smul_apply, ha]; exact smul_comm _ _ _
  | basis k =>
    induction b using lin with
    | zero => simp
    | add _ _ ha hb => simp only [map_add, ha, hb, smul_add]
    | smul _ _ ha => simp only [map_smul, ha]; exact smul_comm _ _ _
    | basis l => simp [braidLinear, hi, hj]

private theorem interchange_dx {n m : ℕ} {x : V A.B} {y : V B.B}
    (hx : x ∈ G A.g n) (hy : y ∈ G B.g m) (a : V A.B) (b : V B.B) :
    braidLinear A B (tens (tens a (A.d x)) (tens y b)) =
      (-1 : 𝕜) ^ (n * m) • tens (tens a (sign B y)) (tens (A.d x) b) := by
  cases n with
  | zero => simp [A.d_zero hx]
  | succ n =>
    rw [interchange A B (A.d_mem hx) hy, sign_mem B hy]
    simp only [Nat.add_sub_cancel, Nat.succ_mul, pow_add, map_smul, LinearMap.smul_apply,
      smul_smul, mul_assoc]
    rw [← mul_pow]
    norm_num

private theorem interchange_dy {n m : ℕ} {x : V A.B} {y : V B.B}
    (hx : x ∈ G A.g n) (hy : y ∈ G B.g m) (a : V A.B) (b : V B.B) :
    braidLinear A B (tens (tens a (sign A x)) (tens (B.d y) b)) =
      (-1 : 𝕜) ^ (n * m) • tens (tens a (B.d y)) (tens x b) := by
  cases m with
  | zero => simp [B.d_zero hy]
  | succ m =>
    rw [interchange A B (sign_grading A hx) (B.d_mem hy), sign_mem A hx]
    simp only [Nat.add_sub_cancel, Nat.mul_succ, pow_add, map_smul, LinearMap.smul_apply,
      smul_smul]

private theorem interchange_d {n m : ℕ} {x : V A.B} {y : V B.B}
    (hx : x ∈ G A.g n) (hy : y ∈ G B.g m) (a : V A.B) (b : V B.B) :
    (tensor (tensor A B) (tensor A B)).d
      (braidLinear A B (tens (tens a x) (tens y b))) =
      braidLinear A B ((tensor (tensor A A) (tensor B B)).d
        (tens (tens a x) (tens y b))) := by
  rw [interchange A B hx hy, map_smul, d_tens, d_tens, d_tens, d_tens, d_tens, d_tens,
    sign_tens, sign_tens]
  simp only [map_add, LinearMap.add_apply,
    interchange_dx A B hx hy, interchange_dy A B hx hy,
    interchange A B (sign_grading A hx) (sign_grading B hy), interchange A B hx hy, smul_add]
  exact add_add_add_comm _ _ _ _

/-- Interchange the middle tensor factors with the Koszul sign. -/
def braid : Morphism (tensor (tensor A A) (tensor B B)) (tensor (tensor A B) (tensor A B)) where
  app := braidLinear A B
  d := by
    intro z
    induction z using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨⟨i, j⟩, k, l⟩ := p
      simpa only [tens_e] using
        interchange_d A B (e_mem _ j) (e_mem _ k) (e i) (e l)
  g := by
    intro n z hz
    refine glin hz (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) (fun p hp ↦ ?_)
    · rw [map_add]
      exact Submodule.add_mem _ ha hb
    · rw [map_smul]
      exact Submodule.smul_mem _ r ha
    obtain ⟨⟨i,j⟩, k,l⟩ := p
    change A.g i + A.g j + (B.g k + B.g l) = n at hp
    rw [← hp, add_add_add_comm, braidLinear, extend_e]
    exact Submodule.smul_mem _ _ (e_mem (tensor (tensor A B) (tensor A B)).g ((i,k),j,l))
  a := by
    intro z
    induction z using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨⟨i, j⟩, k, l⟩ := p
      rw [braidLinear, extend_e, map_smul, aug_e, aug_e]
      simp only [tensorDegree, smul_eq_mul]
      by_cases hj : A.g j = 0
      · simp [hj, and_assoc]
      · simp [hj]

theorem braid_tens {n m : ℕ} {x : V A.B} {y : V B.B}
    (hx : x ∈ G A.g n) (hy : y ∈ G B.g m) (a : V A.B) (b : V B.B) :
    (braid A B).app (tens (tens a x) (tens y b)) =
      (-1 : 𝕜) ^ (n * m) • tens (tens a y) (tens x b) :=
  interchange A B hx hy a b

end TopologyByExample.CWComplexes.Hopf
