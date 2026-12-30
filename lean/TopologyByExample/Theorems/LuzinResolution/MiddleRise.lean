/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Middle
public import TopologyByExample.Theorems.LuzinResolution.Continuity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Raising the midpoint section

The numerator is unchanged when points are raised vertically.
Hence every absolute coordinate decreases. This suffices for
continuity at all the chosen points on the exceptional fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Midpoint

open scoped unitInterval

variable {E : Set ℝ}

/-- Raise the height without moving either of the other two base coordinates. -/
def zero (E : Set ℝ) : Correction (∅ : Set E) :=
  ⟨fun _ ↦ 0, fun _ ↦ by simp, fun _ _ ↦ continuousAt_const, fun _ hx ↦ hx.elim⟩

theorem u_zero (s : I) (p : Space E) : u ((zero E).push s p) = u p := by
  rw [(zero E).u_push]
  simp [zero]

theorem height (s : I) (p : Space E) :
    v ((zero E).push s p) = max (v p) ((s : ℝ) ^ 2) := by
  rw [(zero E).v_push, rise, add_max, add_zero]
  congr 1
  ring

/-- Vertical motion decreases all absolute values. -/
theorem decreases (s : I) (p : Space E) (x : E) :
    |z x ((zero E).push s p)| ≤ |z x p| := by
  rcases s.property.1.eq_or_lt with hs | hs
  · rw [show s = 0 from Subtype.ext hs.symm, Correction.push_zero]
  let q := (zero E).push s p
  have hp : 0 < v q + |t q - x| := add_pos_of_pos_of_nonneg
    ((zero E).positive s hs p) (abs_nonneg _)
  have h : (v q + |t q - x|) * z x q = (v p + |t p - x|) * z x p := by
    rw [law, law, u_zero, (zero E).t_push]
  have h' := congrArg abs h
  rw [abs_mul, abs_mul, abs_of_pos hp,
    abs_of_nonneg (add_nonneg (nonneg_v p) (abs_nonneg _))] at h'
  apply le_of_mul_le_mul_left _ hp
  exact h'.trans_le <| mul_le_mul_of_nonneg_right
    (by rw [(zero E).t_push, height]; exact add_le_add_left (le_max_left _ _) _)
    (abs_nonneg _)

/-- No unselected free value needs to be matched at the initial time. -/
theorem continuous_push (E : Set ℝ) :
    Continuous (fun a : I × Section E ↦ (zero E).push a.1 a.2.val) := by
  let i (a : I × Section E) : I × Space E := (a.1, a.2.val)
  have hi : Continuous i := continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)
  refine continuous_iff_continuousAt.mpr fun a ↦ tendsto_of_coordinates
    (((zero E).base_cont (i a)).tendsto.comp (hi.tendsto a)) ?_
  intro x hx
  have h : a.1 = 0 := by
    apply Subtype.ext
    exact a.1.property.1.eq_or_lt.elim Eq.symm
      (fun hs ↦ (((zero E).positive _ hs a.2.val).ne' hx.2).elim)
  simp only [h, Correction.push_zero] at hx ⊢
  rw [a.2.property x hx]
  refine squeeze_zero_norm (a := fun b : I × Section E ↦ |z x b.2.val|) ?_ ?_
  · intro b
    rw [Real.norm_eq_abs]
    exact decreases _ _ _
  have hc := (((continuous_z x).comp (continuous_subtypeVal.comp
    (continuous_snd (X := I) (Y := Section E)))).abs.tendsto a)
  simpa only [comp_apply, a.2.property x hx, abs_zero] using hc

end Midpoint

end TopologyByExample.LuzinResolution
