/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.TwoPunctures
public import TopologyByExample.Theorems.PlaneTopology.CirclePhase
public import Mathlib.Analysis.Normed.Module.Ball.RadialEquiv
public import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The configuration space of three ordered points in the complex plane

The starting point, first difference and ratio of successive differences are
global coordinates. Taking polar coordinates on the first difference gives a
product with a circle and the twice-punctured plane.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Function

namespace TopologyByExample

namespace PlaneTriples

/-- The ordered configuration space, realised as an open subset of complex three-space. -/
def region : Set (ℂ × ℂ × ℂ) :=
  {t | t.1 ≠ t.2.1 ∧ t.2.1 ≠ t.2.2 ∧ t.1 ≠ t.2.2}

/-- The space of triples of pairwise distinct complex numbers. -/
abbrev Space := ↥region

/-- The diagonals are closed. -/
theorem isOpen_region : IsOpen region :=
  (isOpen_ne_fun continuous_fst continuous_snd.fst).inter
    ((isOpen_ne_fun continuous_snd.fst continuous_snd.snd).inter
      (isOpen_ne_fun continuous_fst continuous_snd.snd))

/-- The first oriented edge, a point of the punctured plane. -/
def difference (t : Space) : ↥({0}ᶜ : Set ℂ) :=
  ⟨t.val.2.1 - t.val.1, sub_ne_zero.mpr t.property.1.symm⟩

/-- The ratio of consecutive edge vectors, invariant under affine changes of variable. -/
def ratio (t : Space) : TwoPunctures.Space :=
  let d := (difference t).val
  have hd : d ≠ 0 := (difference t).property
  ⟨(t.val.2.2 - t.val.2.1) / d, div_ne_zero (sub_ne_zero.mpr t.property.2.1.symm) hd, by
    intro h
    have he : t.val.2.2 - t.val.2.1 = -1 * (t.val.2.1 - t.val.1) := (div_eq_iff hd).mp h
    exact t.property.2.2 (by linear_combination -he)⟩

/-- The affine normalisation is reversible and continuous in both directions. -/
def affineCoordinates : Space ≃ₜ TwoPunctures.Space × ↥({0}ᶜ : Set ℂ) × ℂ where
  toFun t := (ratio t, difference t, t.val.1)
  invFun q :=
    let p := q.1.val
    let d := q.2.1.val
    let a := q.2.2
    have hd : d ≠ 0 := q.2.1.property
    ⟨(a, a + d, a + d + p * d), by
      change a ≠ a + d ∧ a + d ≠ a + d + p * d ∧ a ≠ a + d + p * d
      refine ⟨fun h ↦ hd (by linear_combination -h), fun h ↦
        (mul_ne_zero q.1.property.1 hd) (by linear_combination -h), fun h ↦ ?_⟩
      have he : p + 1 ≠ 0 := by
        rw [← sub_neg_eq_add p 1, sub_ne_zero]
        exact q.1.property.2
      exact (mul_ne_zero he hd) (by linear_combination -h)⟩
  left_inv t := by
    have hd : t.val.2.1 - t.val.1 ≠ 0 := (difference t).property
    apply Subtype.ext
    simp only [ratio, difference, div_mul_cancel₀ _ hd, add_sub_cancel]
  right_inv q := by
    have hd : q.2.1.val ≠ 0 := q.2.1.property
    refine Prod.ext (Subtype.ext ?_) (Prod.ext (Subtype.ext ?_) rfl)
    · simp only [ratio, difference, add_sub_cancel_left, mul_div_cancel_right₀ _ hd]
    simp only [difference, add_sub_cancel_left]
  continuous_toFun := by
    have hd : Continuous (fun t : Space ↦ t.val.2.1 - t.val.1) := by fun_prop
    have hr : Continuous ratio :=
      (Continuous.div (by fun_prop) hd (fun t ↦ (difference t).property)).subtype_mk _
    exact hr.prodMk ((hd.subtype_mk _).prodMk continuous_subtypeVal.fst)
  continuous_invFun := by apply Continuous.subtype_mk; fun_prop

/-- Phase and logarithmic radius on the punctured plane. -/
def polar : ↥({0}ᶜ : Set ℂ) ≃ₜ Circle × ℝ :=
  (homeomorphUnitSphereProd ℂ).trans
    ((Homeomorph.refl Circle).prodCongr Real.expOrderIso.toHomeomorph.symm)

/-- The first polar coordinate is radial projection. -/
theorem polar_fst (z : ↥({0}ᶜ : Set ℂ)) :
    (polar z).1 = circlePhase z.val z.property := by
  apply Circle.ext
  change (1 : ℝ) • ‖z.val‖⁻¹ • z.val = ‖z.val‖⁻¹ • z.val
  rw [one_smul]

/-- Separate the contractible coordinates from the ratio and direction. -/
def coordinates : Space ≃ₜ (TwoPunctures.Space × Circle) × (ℝ × ℂ) :=
  affineCoordinates.trans <|
    ((Homeomorph.refl _).prodCongr
      ((polar.prodCongr (Homeomorph.refl ℂ)).trans (Homeomorph.prodAssoc _ _ _))).trans
      (Homeomorph.prodAssoc _ _ _).symm

/-- The first two coordinates of this product are geometric invariants
under translation and positive rescaling. -/
theorem coordinates_fst (x : Space) :
    (coordinates x).1 = (ratio x, circlePhase (difference x).val (difference x).property) :=
  Prod.ext rfl (polar_fst _)

end PlaneTriples

end TopologyByExample
