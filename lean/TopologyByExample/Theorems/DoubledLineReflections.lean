/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.LeafBundle017

/-!
# Exchanging points of the everywhere doubled line

Reflect the underlying line and use at most two transpositions of a point with its twin
to put the images on the prescribed sheets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.EverywhereDoubledLine

/-- Send the real coordinate `t` to `a - t` and keep the sheet. -/
private def reflect (a : ℝ) (x : EverywhereDoubledLine) := pt (a - coord x) (toProd x).2

private theorem continuous_reflect (a : ℝ) : Continuous (reflect a) := by
  refine continuous_iff.mpr fun q ↦ ?_
  have hc : Continuous fun t : ℝ ↦ chart (reflect a q) (a - t) :=
    (continuous_chart _).comp (continuous_const.sub continuous_id)
  apply hc.congr
  intro t
  change chart (reflect a q) (a - t) = reflect a (chart q t)
  by_cases h : t = coord q
  · rw [h, chart_coord]
    exact chart_coord (reflect a q)
  have h' : a - t ≠ coord (reflect a q) := fun he ↦ h (sub_right_inj.mp he)
  rw [chart_of_ne h', chart_of_ne h]
  rfl

/-- The reflection as a homeomorphism, equal to its own inverse. -/
private def reflection (a : ℝ) : EverywhereDoubledLine ≃ₜ EverywhereDoubledLine :=
  let hi : Function.Involutive (reflect a) := fun x ↦ by
    change pt (a - (a - coord x)) (toProd x).2 = x
    rw [sub_sub_cancel, pt_coord]
  ⟨hi.toPerm, continuous_reflect a, continuous_reflect a⟩

/-- A reflection followed by transpositions over the two chosen coordinates exchanges any
pair of points. -/
theorem bihomogeneous : BihomogeneousSpace EverywhereDoubledLine := by
  classical
  refine ⟨fun x y ↦ ?_⟩
  by_cases h : coord x = coord y
  · have hc := swapContinuous _ _ h
    exact ⟨⟨Equiv.swap x y, hc, hc⟩, Equiv.swap_apply_left _ _, Equiv.swap_apply_right _ _⟩
  let e := reflection (coord x + coord y)
  have hx : coord (e x) = coord y := add_sub_cancel_left _ _
  have hy : coord (e y) = coord x := add_sub_cancel_right _ _
  have h₁ := swapContinuous _ _ hx
  have h₂ := swapContinuous _ _ hy
  let f : EverywhereDoubledLine ≃ₜ EverywhereDoubledLine := ⟨Equiv.swap (e x) y, h₁, h₁⟩
  let g : EverywhereDoubledLine ≃ₜ EverywhereDoubledLine := ⟨Equiv.swap (e y) x, h₂, h₂⟩
  refine ⟨(e.trans f).trans g, ?_, ?_⟩
  · change Equiv.swap (e y) x (Equiv.swap (e x) y (e x)) = y
    rw [Equiv.swap_apply_left]
    exact Equiv.swap_apply_of_ne_of_ne
      (fun he ↦ h (hy.symm.trans (congrArg coord he.symm))) (fun he ↦ h (congrArg coord he.symm))
  · change Equiv.swap (e y) x (Equiv.swap (e x) y (e y)) = x
    rw [Equiv.swap_apply_of_ne_of_ne
      (show e y ≠ e x from fun he ↦ h (congrArg coord (e.injective he.symm)))
      (show e y ≠ y from fun he ↦ h (hy.symm.trans (congrArg coord he))),
      Equiv.swap_apply_left]

end TopologyByExample.EverywhereDoubledLine
