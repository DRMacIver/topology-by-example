/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceRegular
import Mathlib.Tactic.NormNum

/-!
# Plane coordinates with a prescribed second component

A noncritical scalar function gives one component of a regular
coordinate change. One of the two standard coordinates supplies the
other component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open Complex

/-- Assemble a complex-valued map from two real coordinates. -/
def pair (u v : ℂ → ℝ) (z : ℂ) := equivRealProdCLM.symm (u z, v z)

theorem pair_re (u v : ℂ → ℝ) (z : ℂ) : (pair u v z).re = u z := rfl

theorem pair_im (u v : ℂ → ℝ) (z : ℂ) : (pair u v z).im = v z := rfl

theorem pair_regular_iff {u v : ℂ → ℝ} {z : ℂ}
    (hu : ContDiffAt ℝ 2 u z) (hv : ContDiffAt ℝ 2 v z) :
    Regular (pair u v) z ↔ ∀ w : ℂ, fderiv ℝ u z w = 0 → fderiv ℝ v z w = 0 → w = 0 := by
  have hs : ContDiffAt ℝ 2 (pair u v) z :=
    equivRealProdCLM.symm.contDiff.contDiffAt.comp z (hu.prodMk hv)
  have hd := equivRealProdCLM.symm.hasFDerivAt.comp z
    ((hu.differentiableAt (by norm_num)).hasFDerivAt.prodMk
      (hv.differentiableAt (by norm_num)).hasFDerivAt)
  have ha (w : ℂ) : fderiv ℝ (pair u v) z w =
      equivRealProdCLM.symm (fderiv ℝ u z w, fderiv ℝ v z w) :=
    DFunLike.congr_fun hd.fderiv w
  constructor
  · intro h w hw hw'
    apply h.injective
    rw [ha, hw, hw', map_zero]
    exact map_zero equivRealProdCLM.symm
  intro h
  refine ⟨hs, fun a b hab ↦ sub_eq_zero.mp (h (a - b) ?_ ?_)⟩
  · rw [ha, ha] at hab
    rw [map_sub, sub_eq_zero]
    exact congrArg Prod.fst (equivRealProdCLM.symm.injective hab)
  · rw [ha, ha] at hab
    rw [map_sub, sub_eq_zero]
    exact congrArg Prod.snd (equivRealProdCLM.symm.injective hab)

theorem expand_real (z : ℂ) : z.re • (1 : ℂ) + z.im • I = z := by
  rw [Complex.real_smul, Complex.real_smul, mul_one, re_add_im]

theorem Regular.flatten {f : ℂ → ℝ} {z : ℂ}
    (hf : ContDiffAt ℝ 2 f z) (hd : fderiv ℝ f z ≠ 0) :
    ∃ g : ℂ → ℂ, Regular g z ∧ ∀ w, (g w).im = f w - 1 := by
  let v := fun w ↦ f w - 1
  have hv : ContDiffAt ℝ 2 v z := hf.sub contDiffAt_const
  have he : fderiv ℝ v z = fderiv ℝ f z :=
    ((hf.differentiableAt (by norm_num)).hasFDerivAt.sub_const 1).fderiv
  have h (w : ℂ) : fderiv ℝ f z w =
      w.re * fderiv ℝ f z 1 + w.im * fderiv ℝ f z I := by
    conv_lhs => rw [← expand_real w]
    rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
  by_cases ha : fderiv ℝ f z I = 0
  · have hb : fderiv ℝ f z 1 ≠ 0 := by
      intro hb
      apply hd
      ext w
      simp only [h w, hb, ha, mul_zero, add_zero, zero_apply]
    refine ⟨pair imCLM v,
      (pair_regular_iff imCLM.contDiff.contDiffAt hv).mpr ?_, fun _ ↦ rfl⟩
    intro w hw hw'
    rw [imCLM.hasFDerivAt.fderiv, imCLM_apply] at hw
    rw [he, h, ha, mul_zero, add_zero] at hw'
    exact Complex.ext ((mul_eq_zero.mp hw').resolve_right hb) hw
  refine ⟨pair reCLM v,
    (pair_regular_iff reCLM.contDiff.contDiffAt hv).mpr ?_, fun _ ↦ rfl⟩
  intro w hw hw'
  rw [reCLM.hasFDerivAt.fderiv, reCLM_apply] at hw
  rw [he, h, hw, zero_mul, zero_add] at hw'
  exact Complex.ext hw ((mul_eq_zero.mp hw').resolve_right ha)

end TopologyByExample.FixedPointIndex.Surface
