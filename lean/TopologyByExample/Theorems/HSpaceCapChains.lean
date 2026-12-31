/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopf
import Mathlib.Tactic.TypeStar

/-!
# Cap operators on total chains

A left or right cap with a cocycle takes cycles to cycles.
For a coboundary the cap is a sum of an operator applied to the
boundary of the input and a boundary. The degree signs allow
inhomogeneous functionals in both formulas.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf.Split

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

/-- Choice of the tensor factor on which to evaluate a functional. -/
inductive Side
  | left
  | right

namespace Side

variable (a : Side) {A B : Chains.{u}}

/-- Evaluate a functional in the chosen factor. -/
def apply (A : Chains.{u}) (u : V A.B →ₗ[𝕜] 𝕜) : V (A.B × A.B) →ₗ[𝕜] V A.B :=
  match a with
  | left => cap u
  | right => capR u

/-- Operator on boundaries in the cap formula. -/
def step (A : Chains.{u}) (ψ : V A.B →ₗ[𝕜] 𝕜) : V (A.B × A.B) →ₗ[𝕜] V A.B :=
  match a with
  | left => cap ψ
  | right => (sign A).comp (capR ψ)

/-- Evaluation commutes with a pair of chain maps. -/
theorem apply_map (f : Morphism A B) (u : V B.B →ₗ[𝕜] 𝕜) (w) :
    a.apply B u ((tmap f f).app w) = f.app (a.apply A (u.comp f.app) w) := by
  induction w using lin with
  | zero => simp
  | add _ _ h k => simp [h, k]
  | smul r _ h => simp [h]
  | basis p =>
    obtain ⟨i, j⟩ := p
    rw [← tens_e, tmap_tens]
    cases a <;> simp only [apply, cap_tens, capR_tens, LinearMap.comp_apply, map_smul]

private theorem sign_map (f : Morphism A B) (x) :
    sign B (f.app x) = f.app (sign A x) := by
  induction x using lin with
  | zero => simp
  | add _ _ h k => simp [h, k]
  | smul r _ h => simp [h]
  | basis i => rw [sign_mem B (f.g (e_mem _ i)), sign_e, map_smul]

/-- The boundary operator in the formula is natural as well. -/
theorem step_map (f : Morphism A B) (u : V B.B →ₗ[𝕜] 𝕜) (w) :
    a.step B u ((tmap f f).app w) = f.app (a.step A (u.comp f.app) w) := by
  cases a with
  | left => exact left.apply_map f u w
  | right =>
    change sign B (right.apply B u _) = f.app (sign A (right.apply A _ w))
    rw [apply_map, sign_map]

private theorem sign_twice (A : Chains.{u}) (x : V A.B) :
    sign A (sign A x) = x := by
  induction x using lin with
  | zero => simp
  | add _ _ h k => simp [h, k]
  | smul r _ h => simp [h]
  | basis i =>
    rw [sign_e, map_smul, sign_e, smul_smul, ← mul_pow, neg_mul_neg, one_mul,
      one_pow, one_smul]

private theorem step_d (ψ : V A.B →ₗ[𝕜] 𝕜) (w : V (A.B × A.B)) :
    a.step A ψ ((tensor A A).d w) =
      a.apply A (ψ.comp A.d) w + A.d (match a with
        | left => cap (ψ.comp (sign A)) w
        | right => -sign A (capR ψ w)) := by
  cases a <;> induction w using lin with
  | zero => simp
  | add _ _ h k => simp only [map_add, h, k, neg_add, add_add_add_comm]
  | smul r _ h => simp only [map_smul, h, smul_add, ← smul_neg]
  | basis p =>
    obtain ⟨i, j⟩ := p
    rw [← tens_e, d_tens]
    simp only [step, apply, LinearMap.comp_apply, map_add, cap_tens, capR_tens, map_smul,
      sign_twice, sign_d, map_neg, smul_neg, add_comm]

/-- A cap by a coboundary agrees up to a boundary with an operator on
the original boundary. -/
theorem step_boundary (ψ : V A.B →ₗ[𝕜] 𝕜) (w : V (A.B × A.B)) :
    ∃ b, a.step A ψ ((tensor A A).d w) = a.apply A (ψ.comp A.d) w + A.d b :=
  ⟨_, a.step_d ψ w⟩

private theorem apply_d (u : V A.B →ₗ[𝕜] 𝕜) (hu : ∀ x, u (A.d x) = 0)
    (w : V (A.B × A.B)) :
    A.d (a.apply A u w) = match a with
      | left => cap (u.comp (sign A)) ((tensor A A).d w)
      | right => capR u ((tensor A A).d w) := by
  cases a <;> induction w using lin with
  | zero => simp
  | add _ _ h k => simp only [map_add, h, k]
  | smul r _ h => simp only [map_smul, h]
  | basis p =>
    obtain ⟨i, j⟩ := p
    rw [← tens_e, d_tens]
    simp only [apply, LinearMap.comp_apply, map_add, cap_tens, capR_tens, map_smul,
      sign_twice, sign_d, map_neg, hu, neg_zero, zero_smul, add_zero, zero_add]

/-- A cocycle capped with a cycle gives another cycle. -/
theorem cycle (u : V A.B →ₗ[𝕜] 𝕜) (hu : ∀ x, u (A.d x) = 0)
    {w : V (A.B × A.B)} (hw : (tensor A A).d w = 0) :
    A.d (a.apply A u w) = 0 := by
  rw [apply_d a u hu, hw]
  cases a <;> simp

end Side

end TopologyByExample.CWComplexes.Hopf.Split
