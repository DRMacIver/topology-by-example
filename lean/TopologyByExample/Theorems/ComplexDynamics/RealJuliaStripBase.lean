/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaStrip
import TopologyByExample.Theorems.ComplexDynamics.QuadraticExamples

/-!
# The bottom edge of a real Julia strip

The entire bottom is the interval of bounded orbits for the
Chebyshev parameter. We identify it in the plane and in the
quotient presentation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.RealJuliaStrip

variable {L : ℝ} (hL : 0 < L)

/-- The last parameter is the only one with height zero. -/
theorem mem_cylinderBase (x : realJuliaStrip L) :
    x ∈ cylinderBase (coordinates hL) ↔ x.val.1 = -2 := by
  constructor
  · rintro ⟨s, rfl⟩
    change (-2 : ℝ) - L * (0 : I).val = -2
    simp
  · obtain ⟨⟨t, s⟩, rfl⟩ := surjective_coordinates hL x
    change -2 - L * t.val = -2 → _
    intro ht
    have he : t = 0 := Subtype.ext ((mul_eq_zero.mp (sub_eq_self.mp ht)).resolve_left hL.ne')
    exact ⟨s, by rw [he]⟩

/-- The last fibre is the vertical interval with endpoints at
minus and plus two. -/
theorem mem_at_neg_two (hL : 0 < L) (x : ℝ) :
    ((-2, x) : ℝ × ℝ) ∈ realJuliaStrip L ↔ x ∈ Icc (-2) 2 := by
  simp [realJuliaStrip, filledJuliaSet_neg_two, hL.le, abs_le]

/-- Write the base point with dynamical coordinate `x`. -/
noncomputable def basePoint (hL : 0 < L) (x : Icc (-2 : ℝ) 2) :
    cylinderBase (coordinates hL) :=
  ⟨⟨(-2, x.val), (mem_at_neg_two hL _).mpr x.property⟩, (mem_cylinderBase hL _).mpr rfl⟩

/-- The base of the quotient is homeomorphic to a closed interval. -/
noncomputable def baseHomeomorph (hL : 0 < L) :
    Icc (-2 : ℝ) 2 ≃ₜ cylinderBase (coordinates hL) := by
  have hc : Continuous (basePoint hL) :=
    ((continuous_const.prodMk continuous_subtypeVal).subtype_mk _).subtype_mk _
  have hi : Function.Injective (basePoint hL) := fun _ _ he ↦
    Subtype.ext (congrArg (fun x ↦ x.val.val.2) he)
  have hs : Function.Surjective (basePoint hL) := by
    rintro ⟨⟨⟨b, x⟩, hx⟩, h⟩
    obtain rfl : b = -2 := (mem_cylinderBase hL _).mp h
    exact ⟨⟨x, (mem_at_neg_two hL x).mp hx⟩, rfl⟩
  exact (Equiv.ofBijective (basePoint hL) ⟨hi, hs⟩).toHomeomorphOfContinuousClosed
    hc hc.isClosedMap

end TopologyByExample.RealJuliaStrip
