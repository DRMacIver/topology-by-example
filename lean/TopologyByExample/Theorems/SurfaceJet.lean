/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Calculus.ContDiff.Operations
public import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.Topology.MetricSpace.HausdorffDimension
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Perturbing a level set by a small affine function

The forbidden triples of coefficients form a differentiable image
of a planar set, so their complement is dense.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

/-- The coefficients of an affine function of two real variables. -/
abbrev Parameters := ℝ × ℝ × ℝ

/-- Add the affine function with the given coefficients. -/
def tilt (f : ℂ → ℝ) (p : Parameters) (z : ℂ) : ℝ :=
  f z + p.1 * z.re + p.2.1 * z.im + p.2.2

private def badTriple (f : ℂ → ℝ) (z : ℂ) : Parameters :=
  let u := fderiv ℝ f z 1
  let v := fderiv ℝ f z Complex.I
  (-u, -v, 1 - f z + u * z.re + v * z.im)

private theorem differentiableAt_badTriple {f : ℂ → ℝ} {z : ℂ} (hf : ContDiffAt ℝ 2 f z) :
    DifferentiableAt ℝ (badTriple f) z := by
  have hd := (hf.fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)
  have hu := hd.clm_apply (differentiableAt_const (1 : ℂ))
  have hv := hd.clm_apply (differentiableAt_const Complex.I)
  have hk := (differentiableAt_const (1 : ℝ)).sub (hf.differentiableAt (by norm_num))
  exact hu.neg.prodMk (hv.neg.prodMk
    ((hk.add (hu.mul Complex.reCLM.differentiableAt)).add
      (hv.mul Complex.imCLM.differentiableAt)))

private theorem badTriple_eq {f : ℂ → ℝ} {z : ℂ} {p : Parameters}
    (hf : ContDiffAt ℝ 2 f z) (hv : tilt f p z = 1) (hd : fderiv ℝ (tilt f p) z = 0) :
    badTriple f z = p := by
  have hf' := (hf.differentiableAt (by norm_num)).hasFDerivAt
  have ht := ((hf'.add (Complex.reCLM.hasFDerivAt.const_mul p.1)).add
    (Complex.imCLM.hasFDerivAt.const_mul p.2.1)).add_const p.2.2
  have he := ht.fderiv.symm.trans hd
  have hu := DFunLike.congr_fun he 1
  have hw := DFunLike.congr_fun he Complex.I
  simp only [add_apply, smul_apply, smul_eq_mul,
    Complex.reCLM_apply, Complex.imCLM_apply, Complex.one_re, Complex.one_im, Complex.I_re,
    Complex.I_im, mul_one, mul_zero, add_zero, zero_apply] at hu hw
  refine Prod.ext (by change -fderiv ℝ f z 1 = p.1; linarith) (Prod.ext ?_ ?_)
  · change -fderiv ℝ f z Complex.I = p.2.1
    linarith
  · change 1 - f z + fderiv ℝ f z 1 * z.re + fderiv ℝ f z Complex.I * z.im = p.2.2
    rw [show fderiv ℝ f z 1 = -p.1 by linarith,
      show fderiv ℝ f z Complex.I = -p.2.1 by linarith]
    unfold tilt at hv
    linarith

/-- Arbitrarily small affine perturbations give a regular level at one. -/
theorem dense_tilt {f : ℂ → ℝ} {S : Set ℂ} (hf : ∀ z ∈ S, ContDiffAt ℝ 2 f z) :
    Dense {p : Parameters | ∀ z ∈ S, tilt f p z = 1 → fderiv ℝ (tilt f p) z ≠ 0} := by
  have hd : DifferentiableOn ℝ (badTriple f) S :=
    fun z hz ↦ (differentiableAt_badTriple (hf z hz)).differentiableWithinAt
  have hdim : dimH S < Module.finrank ℝ Parameters := by
    refine lt_of_le_of_lt (dimH_mono (subset_univ S)) ?_
    rw [Real.dimH_univ_eq_finrank, Complex.finrank_real_complex]
    exact_mod_cast (show 2 < Module.finrank ℝ Parameters by
      simp [Parameters, Module.finrank_prod])
  refine (hd.dense_compl_image_of_dimH_lt_finrank hdim).mono ?_
  intro p hp z hz hv he
  exact hp ⟨z, hz, badTriple_eq (hf z hz) hv he⟩

end TopologyByExample.FixedPointIndex.Surface
