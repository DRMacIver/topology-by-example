/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaFixedPoints
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import TopologyByExample.Theorems.ComplexDynamics.MandelbrotReal
import Mathlib.Tactic.LinearCombination

/-!
# The right fixed point over the connectedness locus

For c in the Mandelbrot set there is exactly one fixed point
with real part at least one half. It belongs to the Julia set
and varies continuously even at the parabolic cusp. This gives
a right inverse to the parameter projection on the Julia graph.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Complex

namespace TopologyByExample

/-- The parameter for which a given point is fixed. -/
def fixedPointParameter (z : ℂ) : ℂ := z - z ^ 2

/-- The two fixed point branches over the Mandelbrot set, including
their common point. -/
def mandelbrotFixedPoints : Set ℂ := fixedPointParameter ⁻¹' mandelbrotSet

/-- The branch in the right half-plane based at one half. -/
def rightMandelbrotFixedPoints : Set ℂ := mandelbrotFixedPoints ∩ {z : ℂ | 1 / 2 ≤ z.re}

variable {z w c : ℂ}

/-- Continuity of the map from a fixed point to its parameter. -/
theorem continuous_fixedPointParameter : Continuous fixedPointParameter := by
  unfold fixedPointParameter
  fun_prop

/-- The defining equation for a quadratic fixed point. -/
theorem fixedPointParameter_eq_iff :
    fixedPointParameter z = c ↔ quadraticMap c z = z := by
  change z - z ^ 2 = c ↔ z ^ 2 + c = z
  rw [sub_eq_iff_eq_add', eq_comm]

/-- The other fixed point is given by reflection in one half. -/
theorem fixedPointParameter_one_sub (z : ℂ) :
    fixedPointParameter (1 - z) = fixedPointParameter z := by
  unfold fixedPointParameter
  ring

/-- All fixed points over the connectedness locus lie in the
closed disc of radius two. -/
theorem mandelbrotFixedPoints_subset :
    mandelbrotFixedPoints ⊆ closedBall 0 2 := by
  intro z hz
  have he : quadraticMap (fixedPointParameter z) z = z := fixedPointParameter_eq_iff.mp rfl
  have hm : z ∈ filledJuliaSet (fixedPointParameter z) :=
    subset_boundedOrbitSet Bornology.isBounded_singleton (mapsTo_singleton.mpr he) (mem_singleton _)
  have hc := mem_closedBall_zero_iff.mp (mandelbrotSet_subset hz)
  simpa only [max_eq_left hc] using filledJuliaSet_subset _ hm

/-- The full fixed point locus is compact. -/
theorem isCompact_mandelbrotFixedPoints : IsCompact mandelbrotFixedPoints :=
  (isCompact_closedBall _ _).of_isClosed_subset
    (isCompact_mandelbrotSet.isClosed.preimage continuous_fixedPointParameter)
    mandelbrotFixedPoints_subset

/-- Only one half in the vertical line through one half is a
fixed point at a parameter in the Mandelbrot set. -/
theorem eq_half_of_re_eq_half (hz : z ∈ mandelbrotFixedPoints) (he : z.re = 1 / 2) :
    z = 1 / 2 := by
  have hw : fixedPointParameter z = ((1 / 4 + z.im ^ 2 : ℝ) : ℂ) := by
    apply Complex.ext <;> simp [fixedPointParameter, sq, he] <;> ring
  change fixedPointParameter z ∈ mandelbrotSet at hz
  rw [hw] at hz
  have hi : z.im = 0 := by nlinarith [(ofReal_mem_mandelbrotSet_iff.mp hz).2]
  apply Complex.ext <;> simp [he, hi]

/-- Every parameter of the Mandelbrot set has a unique right fixed
point, with equality in the real part bound only at the cusp. -/
theorem bijOn_right_fixedPointParameter :
    BijOn fixedPointParameter rightMandelbrotFixedPoints mandelbrotSet := by
  refine ⟨fun _ hz ↦ hz.1, ?_, ?_⟩
  · intro z hz w hw h
    have he : (z - w) * (1 - z - w) = 0 := by
      unfold fixedPointParameter at h
      linear_combination h
    rcases mul_eq_zero.mp he with h₁ | h₁
    · exact sub_eq_zero.mp h₁
    have hr := congrArg re h₁
    rw [sub_re, sub_re, one_re, zero_re] at hr
    have hx : 1 / 2 ≤ z.re := hz.2
    have hy : 1 / 2 ≤ w.re := hw.2
    exact (eq_half_of_re_eq_half hz.1 (by linarith)).trans
      (eq_half_of_re_eq_half hw.1 (by linarith)).symm
  · intro c hc
    obtain ⟨z, hz⟩ := exists_quadraticMap_fixed c
    have he := fixedPointParameter_eq_iff.mpr hz
    by_cases h : 1 / 2 ≤ z.re
    · exact ⟨z, ⟨show fixedPointParameter z ∈ mandelbrotSet by rwa [he], h⟩, he⟩
    · have hw := (fixedPointParameter_one_sub z).trans he
      refine ⟨1 - z, ⟨show fixedPointParameter (1 - z) ∈ mandelbrotSet by rwa [hw], ?_⟩, hw⟩
      change 1 / 2 ≤ (1 - z).re
      rw [sub_re, one_re]
      linarith

/-- The right branch is a copy of the whole Mandelbrot set. The
inverse of this homeomorphism sends a point z to z − z². -/
noncomputable def rightFixedPointHomeomorph : mandelbrotSet ≃ₜ rightMandelbrotFixedPoints := by
  have : CompactSpace rightMandelbrotFixedPoints :=
    isCompact_iff_compactSpace.mp (isCompact_mandelbrotFixedPoints.inter_right
      (isClosed_le continuous_const continuous_re))
  let f := bijOn_right_fixedPointParameter.mapsTo.restrict
  have hf : Continuous f := (continuous_fixedPointParameter.comp continuous_subtypeVal).subtype_mk _
  exact ((Equiv.ofBijective f
    bijOn_right_fixedPointParameter.bijective).toHomeomorphOfContinuousClosed
    hf hf.isClosedMap).symm

/-- This branch really consists of fixed points of the corresponding
polynomial. -/
theorem quadraticMap_rightFixedPoint (c : mandelbrotSet) :
    quadraticMap c.val (rightFixedPointHomeomorph c).val = (rightFixedPointHomeomorph c).val :=
  fixedPointParameter_eq_iff.mp
    (congrArg Subtype.val (rightFixedPointHomeomorph.symm_apply_apply c))

/-- The right fixed point is repelling or equal to the parabolic
fixed point at the cusp. In particular it always lies in the Julia set. -/
theorem rightFixedPoint_mem_juliaSet (c : mandelbrotSet) :
    (rightFixedPointHomeomorph c).val ∈ juliaSet c.val := by
  let z := rightFixedPointHomeomorph c
  have hf : quadraticMap c.val z.val = z.val := quadraticMap_rightFixedPoint c
  rcases (show 1 / 2 ≤ z.val.re from z.property.2).eq_or_lt with he | hl
  · have hz := eq_half_of_re_eq_half z.property.1 he.symm
    have he := fixedPointParameter_eq_iff.mpr hf
    change z.val ∈ juliaSet c.val
    rw [← he, hz, show fixedPointParameter (1 / 2) = 1 / 4 from
      by unfold fixedPointParameter; ring]
    exact half_mem_juliaSet_quarter
  · apply mem_juliaSet_of_repelling_periodic (p := 1) one_pos hf
    rw [Function.iterate_one, norm_deriv_quadraticMap]
    linarith [hl.trans_le (re_le_norm _)]

end TopologyByExample
