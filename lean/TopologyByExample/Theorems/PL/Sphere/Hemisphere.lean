/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Realization.Collar
public import Mathlib.Analysis.Normed.Module.RCLike.Real
public import Mathlib.Analysis.Normed.Group.Constructions
public import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Tactic.Linarith

/-!
# The upper hemisphere of the product sphere

In the maximum norm a meridian first traverses the top face of the
unit ball and then descends its side. The sum of the horizontal distance
from the axis and the vertical distance from the top recovers the parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Metric Set
open scoped unitInterval

/-- The part of the unit sphere of E × ℝ at nonnegative height, for the
maximum norm on the product. -/
abbrev UpperHemisphere (E : Type*) [NormedAddCommGroup E] :=
  {z : E × ℝ // max ‖z.1‖ z.2 = 1 ∧ 0 ≤ z.2}

namespace UpperHemisphere

variable {E : Type*} [NormedAddCommGroup E]

/-- The upper pole of the sphere. -/
def pole (E : Type*) [NormedAddCommGroup E] : UpperHemisphere E :=
  ⟨(0, 1), by rw [norm_zero, max_eq_right zero_le_one], zero_le_one⟩

/-- The horizontal equator at height zero. -/
def equator (x : sphere (0 : E) 1) : UpperHemisphere E :=
  ⟨(x.val, 0), by rw [norm_eq_of_mem_sphere, max_eq_left zero_le_one], le_rfl⟩

private def radius (t : I) : ℝ := min (2 * t.val) 1

private def height (t : I) : ℝ := min (2 - 2 * t.val) 1

private theorem radius_nonneg (t : I) : 0 ≤ radius t :=
  le_min (mul_nonneg zero_le_two t.property.1) zero_le_one

private theorem radius_pos {t : I} (ht : t ≠ 0) : 0 < radius t :=
  lt_min (mul_pos zero_lt_two (t.property.1.lt_of_ne fun h ↦ ht (Subtype.ext h.symm)))
    zero_lt_one

private theorem height_nonneg (t : I) : 0 ≤ height t :=
  le_min (by linarith only [t.property.2]) zero_le_one

private theorem parameters (t : I) :
    max (radius t) (height t) = 1 ∧ radius t + 1 - height t = 2 * t.val := by
  unfold radius height
  rcases le_total (2 * t.val) 1 with h | h
  · rw [min_eq_left h, min_eq_right (show 1 ≤ 2 - 2 * t.val by linarith), max_eq_right h]
    exact ⟨rfl, add_sub_cancel_right _ _⟩
  · have h' : 2 - 2 * t.val ≤ 1 := by linarith
    rw [min_eq_right h, min_eq_left h', max_eq_left h']
    exact ⟨rfl, by linarith⟩

private theorem parameters_onto {r h : ℝ} (hr : 0 ≤ r) (hh : 0 ≤ h) (hm : max r h = 1) :
    ∃ t : I, radius t = r ∧ height t = h := by
  have hr' := (le_max_left _ _).trans_eq hm
  have hh' := (le_max_right _ _).trans_eq hm
  let t : I := ⟨(r + 1 - h) / 2, by linarith, by linarith⟩
  have ht : 2 * t.val = r + 1 - h := by
    change 2 * ((r + 1 - h) / 2) = _
    linarith
  refine ⟨t, ?_⟩
  unfold radius height
  rw [ht]
  rcases le_total r h with hle | hle
  · rw [max_eq_right hle] at hm
    subst h
    rw [add_sub_cancel_right, min_eq_left hr', min_eq_right (show 1 ≤ 2 - r by linarith)]
    exact ⟨rfl, rfl⟩
  · rw [max_eq_left hle] at hm
    subst r
    rw [min_eq_right (show 1 ≤ 1 + 1 - h by linarith), show 2 - (1 + 1 - h) = h by linarith,
      min_eq_left hh']
    exact ⟨rfl, rfl⟩

variable [NormedSpace ℝ E]

private theorem norm_scaled (t : I) (x : sphere (0 : E) 1) :
    ‖radius t • x.val‖ = radius t := by
  rw [norm_smul_of_nonneg (radius_nonneg t), norm_eq_of_mem_sphere, mul_one]

/-- A meridian from the pole to the equator, linear on each half. -/
private def meridian (p : I × sphere (0 : E) 1) : UpperHemisphere E :=
  ⟨(radius p.1 • p.2.val, height p.1), by rw [norm_scaled]; exact (parameters _).1,
    height_nonneg _⟩

/-- The meridians vary continuously with both the parameter and the endpoint. -/
private theorem continuous_meridian :
    Continuous (meridian : I × sphere (0 : E) 1 → UpperHemisphere E) := by
  have ht : Continuous (fun p : I × sphere (0 : E) 1 ↦ 2 * p.1.val) :=
    continuous_const.mul (continuous_subtypeVal.comp continuous_fst)
  exact Continuous.subtype_mk
    (((ht.min (continuous_const (y := 1))).smul (continuous_subtypeVal.comp continuous_snd)).prodMk
      (((continuous_const (y := 2)).sub ht).min (continuous_const (y := 1)))) _

private theorem meridian_zero (x : sphere (0 : E) 1) :
    meridian (0, x) = pole E := by
  apply Subtype.ext
  change (min (2 * (0 : ℝ)) 1 • x.val, min (2 - 2 * (0 : ℝ)) 1) = ((0 : E), (1 : ℝ))
  rw [mul_zero, sub_zero, min_eq_left zero_le_one, min_eq_right one_le_two, zero_smul]

private theorem meridian_one (x : sphere (0 : E) 1) :
    meridian (1, x) = equator x := by
  apply Subtype.ext
  change (min (2 * (1 : ℝ)) 1 • x.val, min (2 - 2 * (1 : ℝ)) 1) = (x.val, (0 : ℝ))
  rw [mul_one, sub_self, min_eq_right one_le_two, min_eq_left zero_le_one, one_smul]

private theorem meridian_ne_pole {t : I} (ht : t ≠ 0) (x : sphere (0 : E) 1) :
    meridian (t, x) ≠ pole E := by
  intro h
  have hr : ‖radius t • x.val‖ = ‖(0 : E)‖ :=
    congrArg (fun p : UpperHemisphere E ↦ ‖p.val.1‖) h
  rw [norm_scaled, norm_zero] at hr
  exact (radius_pos ht).ne' hr

private theorem meridian_inj {t u : I} {x y : sphere (0 : E) 1} (ht : t ≠ 0)
    (h : meridian (t, x) = meridian (u, y)) : t = u ∧ x = y := by
  have he : radius t • x.val = radius u • y.val :=
    congrArg (fun p : UpperHemisphere E ↦ p.val.1) h
  have hr := congrArg norm he
  rw [norm_scaled, norm_scaled] at hr
  have hh : height t = height u := congrArg (fun p : UpperHemisphere E ↦ p.val.2) h
  have htu : t = u := Subtype.ext (by linarith only [(parameters t).2, (parameters u).2, hr, hh])
  subst u
  exact ⟨rfl, Subtype.ext (smul_right_injective E (radius_pos ht).ne' he)⟩

private theorem meridian_onto (p : UpperHemisphere E) :
    p = pole E ∨ ∃ t x, meridian (t, x) = p := by
  by_cases hp : p.val.1 = 0
  · have h := p.property.1
    rw [hp, norm_zero, max_eq_right p.property.2] at h
    exact Or.inl (Subtype.ext (Prod.ext hp h))
  have hn := (norm_pos_iff.mpr hp).ne'
  obtain ⟨t, hr, hh⟩ := parameters_onto (norm_nonneg _) p.property.2 p.property.1
  let x : sphere (0 : E) 1 := ⟨‖p.val.1‖⁻¹ • p.val.1, by
    rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn]⟩
  refine Or.inr ⟨t, x, Subtype.ext (Prod.ext ?_ hh)⟩
  change radius t • ‖p.val.1‖⁻¹ • p.val.1 = p.val.1
  rw [hr, smul_inv_smul₀ hn]

/-- The closed upper hemisphere is a cone on its equator, including when
the equator is empty. -/
theorem isCone [CompactSpace (sphere (0 : E) 1)] :
    IsCone (range (equator : sphere (0 : E) 1 → UpperHemisphere E)) :=
  IsCone.of_parametrization (pole E) equator meridian continuous_meridian
    meridian_zero meridian_one (fun _ x ht ↦ meridian_ne_pole ht x)
    (fun _ _ _ _ ht _ ↦ meridian_inj ht) meridian_onto

end UpperHemisphere

end TopologyByExample.PL
