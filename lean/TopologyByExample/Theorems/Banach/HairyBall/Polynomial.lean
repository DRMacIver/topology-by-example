/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Integral.Bochner.Set
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# Integrating determinants polynomial in one parameter

Finite sums of continuous coefficients times fixed polynomials are
closed under multiplication. This applies to a determinant of any
size whose entries depend polynomially on a parameter. Integration
on a compact set leaves a polynomial in the parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Polynomial MeasureTheory

namespace TopologyByExample.Banach

variable {E : Type*} [TopologicalSpace E] {A : Set E} {f g : E → ℝ → ℝ}

/-- A family given by finitely many continuous coefficients on a set
and fixed polynomial functions of a real parameter. -/
def PolynomialFamily (A : Set E) (f : E → ℝ → ℝ) : Prop :=
  ∃ (ι : Type) (_ : Fintype ι) (c : ι → E → ℝ) (p : ι → ℝ[X]),
    (∀ i, ContinuousOn (c i) A) ∧ ∀ x ∈ A, ∀ t, f x t = ∑ i, c i x * (p i).eval t

namespace PolynomialFamily

/-- A single product of a coefficient and a polynomial is a family. -/
theorem term {c : E → ℝ} (hc : ContinuousOn c A) (p : ℝ[X]) :
    PolynomialFamily A (fun x t ↦ c x * p.eval t) :=
  ⟨Unit, inferInstance, fun _ ↦ c, fun _ ↦ p, fun _ ↦ hc, fun _ _ _ ↦ by simp⟩

/-- Constants in both variables. -/
theorem const (A : Set E) (r : ℝ) : PolynomialFamily A (fun _ _ ↦ r) := by
  simpa using term (A := A) (c := fun _ ↦ r) continuousOn_const 1

/-- Closure under addition. -/
theorem add (hf : PolynomialFamily A f) (hg : PolynomialFamily A g) :
    PolynomialFamily A (fun x t ↦ f x t + g x t) := by
  obtain ⟨ι, hi, a, p, ha, hp⟩ := hf
  obtain ⟨κ, hk, b, q, hb, hq⟩ := hg
  refine ⟨ι ⊕ κ, inferInstance, Sum.elim a b, Sum.elim p q,
    fun i ↦ by cases i <;> [apply ha; apply hb], fun x hx t ↦ ?_⟩
  dsimp only
  rw [Fintype.sum_sum_type, hp x hx, hq x hx]
  rfl

/-- Closure under multiplication. -/
theorem mul (hf : PolynomialFamily A f) (hg : PolynomialFamily A g) :
    PolynomialFamily A (fun x t ↦ f x t * g x t) := by
  obtain ⟨ι, hi, a, p, ha, hp⟩ := hf
  obtain ⟨κ, hk, b, q, hb, hq⟩ := hg
  refine ⟨ι × κ, inferInstance, fun i x ↦ a i.1 x * b i.2 x,
    fun i ↦ p i.1 * q i.2, fun i ↦ (ha _).mul (hb _), fun x hx t ↦ ?_⟩
  dsimp only
  rw [Fintype.sum_prod_type, hp x hx, hq x hx, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  dsimp only
  rw [eval_mul]
  ring

/-- Closure under finite sums. -/
theorem sum {ι : Type*} (s : Finset ι) {F : ι → E → ℝ → ℝ}
    (hF : ∀ i, PolynomialFamily A (F i)) :
    PolynomialFamily A (fun x t ↦ ∑ i ∈ s, F i x t) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using const A 0
  | @insert a s ha ih => simpa [ha] using (hF a).add ih

/-- Closure under finite products. -/
theorem prod {ι : Type*} (s : Finset ι) {F : ι → E → ℝ → ℝ}
    (hF : ∀ i, PolynomialFamily A (F i)) :
    PolynomialFamily A (fun x t ↦ ∏ i ∈ s, F i x t) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using const A 1
  | @insert a s ha ih => simpa [ha] using (hF a).mul ih

/-- The determinant of a matrix with polynomial families as entries. -/
theorem det {ι : Type*} [Fintype ι] [DecidableEq ι] {M : E → ℝ → Matrix ι ι ℝ}
    (hm : ∀ i j, PolynomialFamily A (fun x t ↦ M x t i j)) :
    PolynomialFamily A (fun x t ↦ (M x t).det) := by
  simp_rw [Matrix.det_apply']
  exact sum _ fun σ ↦ (const A _).mul (prod _ fun i ↦ hm (σ i) i)

/-- Integrating over a compact set gives a polynomial. -/
theorem integral [MeasurableSpace E] [BorelSpace E] [T2Space E]
    (hf : PolynomialFamily A f) (hA : IsCompact A)
    (μ : Measure E) [IsFiniteMeasureOnCompacts μ] :
    ∃ p : ℝ[X], ∀ t, (∫ x in A, f x t ∂μ) = p.eval t := by
  obtain ⟨ι, hi, c, p, hc, hp⟩ := hf
  refine ⟨∑ i, C (∫ x in A, c i x ∂μ) * p i, fun t ↦ ?_⟩
  rw [setIntegral_congr_fun hA.measurableSet (show EqOn (fun x ↦ f x t)
    (fun x ↦ ∑ i, c i x * (p i).eval t) A from fun x hx ↦ hp x hx t),
    integral_finsetSum, eval_finsetSum]
  · exact Finset.sum_congr rfl fun i _ ↦ by rw [eval_mul, eval_C, integral_mul_const]
  · exact fun i _ ↦ ((hc i).integrableOn_compact hA).mul_const _

end PolynomialFamily

end TopologyByExample.Banach
