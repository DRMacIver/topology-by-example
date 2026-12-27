/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Clock
public import TopologyByExample.Spaces.Hoehn.Fold
import Mathlib.Topology.Order.MonotoneContinuity
import Mathlib.Tactic.Linarith

/-!
# Synchronizing the radial parameters of the arms

The given folding maps use physical radii. In the drawing each
half-block takes the same time. The inverse word clock converts
from physical radii to the common drawing parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn OdSpace

/-- The synchronized time at a given physical radius. -/
def phase (n : ℕ) (d : Arm) (r : ℝ) := (clockIso n d).symm (time n d r / 2)

/-- The new radius on this arm, measured from the common hub. -/
def stretch (n : ℕ) (d : Arm) (r : ℝ) := (ticks n : ℝ) - phase n d r

theorem phase_cont (n : ℕ) (d : Arm) : Continuous (phase n d) :=
  (clockIso n d).symm.continuous.comp ((continuous_time n d).div_const _)

theorem phase_antitone (n : ℕ) (d : Arm) : StrictAnti (phase n d) := by
  intro x y h
  apply (clockIso n d).symm.strictMono
  apply div_lt_div_of_pos_right _ (by norm_num : (0 : ℝ) < 2)
  refine (time_antitone n d h.le).lt_of_ne fun he ↦ h.ne ?_
  simpa using congrArg (input n d) he.symm

theorem stretch_cont (n : ℕ) (d : Arm) : Continuous (stretch n d) :=
  continuous_const.sub (phase_cont n d)

theorem stretch_strict (n : ℕ) (d : Arm) : StrictMono (stretch n d) := by
  intro x y h
  unfold stretch
  linarith [phase_antitone n d h]

theorem phase_clock (n : ℕ) (d : Arm) (r : ℝ) :
    clock n d (phase n d r) = time n d r / 2 := (clockIso n d).apply_symm_apply _

theorem phase_zero (n : ℕ) (d : Arm) : phase n d 0 = ticks n := by
  apply (clock_strict n d).injective
  rw [phase_clock, time_zero, clock_end, total]
  ring

theorem phase_two (n : ℕ) (d : Arm) : phase n d 2 = 0 := by
  apply (clock_strict n d).injective
  rw [phase_clock, time_two, clock_zero, zero_div]

theorem stretch_zero (n : ℕ) (d : Arm) : stretch n d 0 = 0 := by
  rw [stretch, phase_zero, sub_self]

theorem phase_mem (n : ℕ) (d : Arm) {r : ℝ} (hr : r ∈ Icc 0 2) :
    phase n d r ∈ Icc (0 : ℝ) (ticks n) :=
  ⟨(phase_two n d).symm.le.trans ((phase_antitone n d).antitone hr.2),
    ((phase_antitone n d).antitone hr.1).trans_eq (phase_zero n d)⟩

theorem phase_track (n : ℕ) (d : Arm) {r : ℝ} (hr : r ∈ Icc 0 2) :
    track n d (2 * clock n d (phase n d r)) = fold n (leg d r) := by
  rw [phase_clock, mul_div_cancel₀ _ (by norm_num), fold_leg _ _ hr]

end TopologyByExample.HoehnCopies
