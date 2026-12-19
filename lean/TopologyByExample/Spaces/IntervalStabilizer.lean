/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWCompactLandmarks

/-!
# Point stabilizers in the interval

A piecewise linear homeomorphism moving the midpoint to one third fixes both endpoints.
For an interior point conjugate reflection in the midpoint by a homeomorphism carrying the
midpoint to that point. This homeomorphism fixes the prescribed point and interchanges
the endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set unitInterval

namespace TopologyByExample

/-- Every point of the unit interval is fixed by a nonidentity homeomorphism. -/
theorem unitInterval_nontrivial_stabilizer (x : I) :
    ∃ e : I ≃ₜ I, e x = x ∧ e ≠ Homeomorph.refl I := by
  let m : I := ⟨1 / 2, by norm_num, by norm_num⟩
  by_cases h : x = 0 ∨ x = 1
  · let r : Ioo (0 : ℝ) 1 := ⟨1 / 3, by norm_num, by norm_num⟩
    refine ⟨intervalMidHomeo r, ?_, ?_⟩
    · rcases h with rfl | rfl <;> simp
    · intro he
      have hm := intervalMidHomeo_half r
      rw [he, Homeomorph.refl_apply] at hm
      norm_num [r] at hm
  · have hx : (x : ℝ) ∈ Ioo (0 : ℝ) 1 :=
      ⟨lt_of_le_of_ne x.property.1 (fun e ↦ h (.inl (Subtype.ext e.symm))),
       lt_of_le_of_ne x.property.2 (fun e ↦ h (.inr (Subtype.ext e)))⟩
    let f := intervalMidHomeo ⟨x.val, hx⟩
    have hfx : f m = x := intervalMidHomeo_half ⟨x.val, hx⟩
    have hm : flipUnitInterval m = m := Subtype.ext (by
      change (1 : ℝ) - 1 / 2 = 1 / 2
      norm_num)
    refine ⟨f.symm.trans (flipUnitInterval.trans f), ?_, ?_⟩
    · change f (flipUnitInterval (f.symm x)) = x
      rw [← hfx, f.symm_apply_apply, hm]
    · intro he
      have hz : f (flipUnitInterval (f.symm (f 0))) = f 0 :=
        DFunLike.congr_fun he (f 0)
      rw [f.symm_apply_apply, flipUnitInterval_zero] at hz
      exact one_ne_zero (f.injective hz)

end TopologyByExample
