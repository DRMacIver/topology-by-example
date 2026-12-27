/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Homeomorphisms.SquareRotation
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# An isotopy to a quarter-turn of the unit square

Follow the segment from one to the imaginary unit in the space of
nonzero complex multipliers and use the radial rotations of the
centered square.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Function
open scoped unitInterval

namespace TopologyByExample.Banach.SquareRotation

/-- Centering and rescaling identify the unit square with the unit
ball for the maximum norm on the complex plane. -/
def center (p : I × I) : ℂ := ⟨2 * (p.1 : ℝ) - 1, 2 * (p.2 : ℝ) - 1⟩

/-- The coordinate change is continuous. -/
theorem continuous_center : Continuous center :=
  Complex.equivRealProdCLM.symm.continuous.comp
    (show Continuous (fun p : I × I ↦ (2 * (p.1 : ℝ) - 1, 2 * (p.2 : ℝ) - 1)) by fun_prop)

/-- The centered square lies in the maximum-norm unit ball. -/
theorem center_le (p : I × I) : squareNorm (center p) ≤ 1 := by
  simp only [squareNorm, center, max_le_iff, abs_le]
  constructor <;> constructor <;>
    linarith [p.1.property.1, p.1.property.2, p.2.property.1, p.2.property.2]

/-- The centering map is injective. -/
theorem injective_center : Injective center := by
  intro p q h
  simp only [Complex.ext_iff, center] at h
  exact Prod.ext (Subtype.ext (by linarith [h.1])) (Subtype.ext (by linarith [h.2]))

/-- Rescaling a coordinate back into the unit interval. -/
theorem half_mem {x : ℝ} (hx : |x| ≤ 1) : (x + 1) / 2 ∈ Icc (0 : ℝ) 1 := by
  rw [abs_le] at hx
  constructor <;> linarith

/-- Radial rotation in unit-square coordinates. -/
def turn {a : ℂ} (ha : a ≠ 0) (p : I × I) : I × I :=
  let z := rotate a (center p)
  have h : squareNorm z ≤ 1 := (squareNorm_rotate ha _).trans_le (center_le p)
  (⟨(z.re + 1) / 2, half_mem ((le_max_left _ _).trans h)⟩,
    ⟨(z.im + 1) / 2, half_mem ((le_max_right _ _).trans h)⟩)

/-- Centering a rotated point recovers the complex formula. -/
theorem center_turn {a : ℂ} (ha : a ≠ 0) (p : I × I) :
    center (turn ha p) = rotate a (center p) := by
  apply Complex.ext <;> simp only [turn, center] <;> linarith

/-- The rotations depend continuously on the multiplier and the point. -/
theorem continuous_turn {X : Type*} [TopologicalSpace X] {a : X → ℂ}
    {p : X → I × I} (ha : Continuous a) (hp : Continuous p) (hne : ∀ x, a x ≠ 0) :
    Continuous fun x ↦ turn (hne x) (p x) := by
  have h := continuous_rotate ha (continuous_center.comp hp) hne
  exact ((((Complex.continuous_re.comp h).add continuous_const).div_const 2).subtype_mk _).prodMk
    ((((Complex.continuous_im.comp h).add continuous_const).div_const 2).subtype_mk _)

/-- The rotation as a self-homeomorphism. -/
def homeomorph {a : ℂ} (ha : a ≠ 0) : (I × I) ≃ₜ (I × I) where
  toFun := turn ha
  invFun := turn (inv_ne_zero ha)
  left_inv p := injective_center (by rw [center_turn, center_turn, rotate_inv ha])
  right_inv p := injective_center (by
    rw [center_turn, center_turn]
    simpa only [inv_inv] using rotate_inv (inv_ne_zero ha) (center p))
  continuous_toFun := continuous_turn continuous_const continuous_id (fun _ ↦ ha)
  continuous_invFun := continuous_turn continuous_const continuous_id (fun _ ↦ inv_ne_zero ha)

/-- The straight segment from one to the imaginary unit. -/
def segment (t : I) : ℂ := ⟨1 - (t : ℝ), t⟩

/-- The chosen segment avoids zero. -/
theorem segment_ne_zero (t : I) : segment t ≠ 0 := by
  intro h
  simp only [segment, Complex.ext_iff, Complex.zero_re, Complex.zero_im] at h
  linarith

/-- The isotopy of the square to its quarter-turn. -/
def quarterTurn (t : I) : (I × I) ≃ₜ (I × I) := homeomorph (segment_ne_zero t)

/-- The isotopy is jointly continuous in time and space. -/
theorem continuous_quarterTurn : Continuous (fun p : I × (I × I) ↦ quarterTurn p.1 p.2) := by
  have hc : Continuous segment := Complex.equivRealProdCLM.symm.continuous.comp
    (show Continuous (fun t : I ↦ (1 - (t : ℝ), (t : ℝ))) by fun_prop)
  exact continuous_turn (hc.comp continuous_fst) continuous_snd (fun p ↦ segment_ne_zero p.1)

/-- The isotopy starts at the identity. -/
theorem quarterTurn_zero (p : I × I) : quarterTurn 0 p = p := by
  apply injective_center
  change center (turn (segment_ne_zero 0) p) = _
  rw [center_turn, show segment 0 = 1 by apply Complex.ext <;> simp [segment], rotate_one]

/-- The endpoint exchanges the axes with one reflection. -/
theorem quarterTurn_one (p : I × I) : quarterTurn 1 p = (σ p.2, p.1) := by
  apply injective_center
  change center (turn (segment_ne_zero 1) p) = _
  rw [center_turn, show segment 1 = Complex.I by apply Complex.ext <;> simp [segment], rotate_I]
  apply Complex.ext <;> simp [center]
  linarith

end TopologyByExample.Banach.SquareRotation
