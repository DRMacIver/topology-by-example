/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Thirds

/-!
# Triangular sectors in a square

Measure radius by the sum of the two coordinates, scaled to leave
a margin at the outer ends of both axes. The parameter across a sector
gives the proportion of the radius along the first axis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Triangle

/-- Radial coordinate in the smaller triangle. -/
def radius : C(I, I) := ⟨fun r ↦ ⟨3 * r.val / 4, by
  constructor <;> linarith [r.property.1, r.property.2]⟩, by fun_prop⟩

theorem radius_val (r : I) : (radius r).val = 3 * r.val / 4 := rfl

theorem radius_lt (r : I) : radius r < 1 := by
  change 3 * r.val / 4 < 1
  linarith [r.property.2]

@[simp] theorem radius_zero : radius 0 = 0 := Subtype.ext (by rw [radius_val]; simp)

theorem radius_inj : Injective radius := by
  intro r t he
  exact Subtype.ext (by linarith [show 3 * r.val / 4 = 3 * t.val / 4 from congrArg Subtype.val he])

theorem radius_surj (t : I) (ht : t.val < 3 / 4) : ∃ r : I, r < 1 ∧ radius r = t := by
  refine ⟨⟨4 * t.val / 3, by constructor <;> linarith [t.property.1]⟩,
    show 4 * t.val / 3 < 1 by linarith, Subtype.ext ?_⟩
  change 3 * (4 * t.val / 3) / 4 = _
  ring

/-- First coordinate in a sector. The other coordinate is obtained by reversing s. -/
def leg (r s : I) : I := radius r * s

theorem leg_val (r s : I) : (leg r s).val = (radius r).val * s.val := rfl

@[simp] theorem leg_zero (r : I) : leg r 0 = 0 := mul_zero _
@[simp] theorem leg_one (r : I) : leg r 1 = radius r := mul_one _
@[simp] theorem zero_leg (s : I) : leg 0 s = 0 := by simp [leg]

theorem leg_lt (r s : I) : leg r s < 1 := by
  exact lt_of_le_of_lt (mul_le_of_le_one_right unitInterval.nonneg' unitInterval.le_one')
    (radius_lt r)

theorem leg_pos {r s : I} (hr : r ≠ 0) (hs : 0 < s) : 0 < leg r s := by
  have hp : 0 < radius r :=
    lt_of_le_of_ne unitInterval.nonneg' fun h ↦ hr (radius_inj (h.symm.trans radius_zero.symm))
  exact mul_pos hp hs

theorem leg_pos' {r s : I} (hr : r ≠ 0) (hs : s < 1) : 0 < leg r (σ s) :=
  leg_pos hr (by rw [unitInterval.lt_symm_comm, unitInterval.symm_zero]; exact hs)

theorem sum (r s : I) : (leg r s).val + (leg r (σ s)).val = (radius r).val := by
  change (radius r).val * s.val + (radius r).val * (1 - s.val) = _
  ring

theorem leg_inj {r s t : I} (hr : r ≠ 0) (he : leg r s = leg r t) : s = t := by
  have h : (radius r).val ≠ 0 :=
    fun h ↦ hr (radius_inj ((Subtype.ext h).trans radius_zero.symm))
  exact Subtype.ext (mul_left_cancel₀ h (congrArg Subtype.val he))

theorem cover (x y : I) (h : x.val + y.val < 3 / 4) :
    ∃ r s, r < 1 ∧ leg r s = x ∧ leg r (σ s) = y := by
  let z : I := ⟨x.val + y.val, add_nonneg x.property.1 y.property.1, by linarith⟩
  obtain ⟨r, hr, he⟩ := radius_surj z h
  have he' : (radius r).val = x.val + y.val := congrArg Subtype.val he
  have : ∃ s, leg r s = x := by
    by_cases hz : x.val + y.val = 0
    · exact ⟨0, (leg_zero r).trans (Subtype.ext (show 0 = x.val by linarith
        [x.property.1, y.property.1]))⟩
    have hp : 0 < x.val + y.val :=
      lt_of_le_of_ne (add_nonneg x.property.1 y.property.1) (Ne.symm hz)
    let s : I := ⟨x.val / (x.val + y.val), div_nonneg x.property.1 hp.le,
      (div_le_one hp).mpr (le_add_of_nonneg_right y.property.1)⟩
    exact ⟨s, Subtype.ext (by rw [leg_val, he']; exact mul_div_cancel₀ x.val hz)⟩
  obtain ⟨s, hs⟩ := this
  have hh := sum r s
  rw [hs, he'] at hh
  exact ⟨r, s, hr, hs, Subtype.ext (add_left_cancel hh)⟩

end TopologyByExample.CWOctagon.Triangle
