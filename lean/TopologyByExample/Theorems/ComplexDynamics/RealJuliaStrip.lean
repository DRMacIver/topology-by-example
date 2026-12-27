/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaCodes
public import TopologyByExample.Theorems.MappingCylinder
import TopologyByExample.Theorems.ComplexDynamics.RealJuliaBand
import Mathlib.Tactic.Linarith

/-!
# The real Julia graph as a mapping cylinder

Take the bounded real orbits over any nondegenerate closed
segment ending at minus two from the left. The graph is a quotient
of the Cantor set times an interval, with identifications confined
to the interval fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample

/-- The graph of bounded real orbits over a segment of length `L`
ending at minus two. -/
def realJuliaStrip (L : ℝ) : Set (ℝ × ℝ) :=
  {p | p.1 ∈ Icc (-2 - L) (-2) ∧ (p.2 : ℂ) ∈ filledJuliaSet p.1}

namespace RealJuliaStrip

variable {L : ℝ} (hL : 0 < L)

/-- Parameter at height `t` on the interval of length `L`. -/
noncomputable def parameter (hL : 0 < L) (t : I) : Iic (-2 : ℝ) :=
  ⟨-2 - L * t.val, sub_le_self _ (mul_nonneg hL.le t.property.1)⟩

/-- The parametrisation of the segment is continuous. -/
theorem continuous_parameter : Continuous (parameter hL) :=
  (continuous_const.sub (continuous_const.mul continuous_subtypeVal)).subtype_mk _

/-- The parametrisation covers exactly the required interval. -/
theorem range_parameter (hL : 0 < L) :
    range (fun t ↦ (parameter hL t).val) = Icc (-2 - L) (-2) := by
  ext c
  constructor
  · rintro ⟨t, rfl⟩
    exact ⟨sub_le_sub_left (mul_le_of_le_one_right hL.le t.property.2) _,
      (parameter hL t).property⟩
  · rintro ⟨hc, hc'⟩
    refine ⟨⟨(-2 - c) / L, div_nonneg (sub_nonneg.mpr hc') hL.le,
      (div_le_one hL).mpr (by linarith)⟩, ?_⟩
    change -2 - L * ((-2 - c) / L) = c
    rw [mul_div_cancel₀ _ hL.ne', sub_sub_cancel]

/-- Quotient map from the product of the unit interval and binary sequences. -/
noncomputable def coordinates (hL : 0 < L) (p : I × (ℕ → Bool)) : realJuliaStrip L := by
  let b := parameter hL p.1
  let z := realJuliaPoint b p.2
  have hz : z ∈ filledJuliaSet b.val := (realJuliaPoint_spec b p.2).1
  have he : (z.re : ℂ) = z :=
    Complex.ext rfl (by simp [(filledJuliaSet_subset_realJuliaBand b.property hz).1])
  exact ⟨(b.val, z.re), (range_parameter hL).subset (mem_range_self p.1), he.symm ▸ hz⟩

/-- The coordinates are continuous even on the interval edge. -/
theorem continuous_coordinates : Continuous (coordinates hL) := by
  have hc := (continuous_parameter hL).comp (continuous_fst (Y := ℕ → Bool))
  exact ((continuous_subtypeVal.comp hc).prodMk
    (continuous_realJuliaPoint.comp (hc.prodMk continuous_snd)).re).subtype_mk _

/-- Every point on the strip has sign coordinates. -/
theorem surjective_coordinates : Surjective (coordinates hL) := by
  rintro ⟨⟨b, x⟩, hb, hx⟩
  obtain ⟨t, rfl⟩ := (range_parameter hL).superset (show b ∈ _ from hb)
  have h : (x : ℂ) ∈ range (realJuliaPoint (parameter hL t)) := by
    rw [range_realJuliaPoint, juliaSet_eq_filledJuliaSet_of_le_neg_two (parameter hL t).property]
    exact hx
  obtain ⟨s, hs⟩ := h
  exact ⟨(t, s), Subtype.ext (Prod.ext rfl (congrArg Complex.re hs))⟩

/-- The Julia strip is a mapping cylinder. -/
theorem isMappingCylinder : IsMappingCylinder (coordinates hL) := by
  have hc := continuous_coordinates hL
  refine ⟨hc.isClosedMap.isQuotientMap hc (surjective_coordinates hL), ?_⟩
  rintro ⟨t, s⟩ ⟨u, r⟩ ht he
  have hp : -2 - L * t.val = -2 - L * u.val :=
    congrArg (fun x ↦ x.val.1) he
  have hu : t = u := Subtype.ext (mul_left_cancel₀ hL.ne' (sub_right_injective hp))
  subst u
  let b := parameter hL t
  have hlt : b.val < -2 := sub_lt_self _ (mul_pos hL
    (lt_of_le_of_ne t.property.1 (fun e ↦ ht (Subtype.ext e.symm))))
  have hi (a : ℕ → Bool) : (realJuliaPoint b a).im = 0 :=
    (filledJuliaSet_subset_realJuliaBand b.property (realJuliaPoint_spec b a).1).1
  refine Prod.ext rfl (injective_realJuliaPoint (b := b) hlt ?_)
  exact Complex.ext (congrArg (fun x ↦ x.val.2) he) ((hi s).trans (hi r).symm)

end RealJuliaStrip

end TopologyByExample
