/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinMode
public import TopologyByExample.Spaces.VerticalBernsteinTable

/-!
# Signed realization of matches

Use the same interpolation argument on the inverse by reversing the constraints.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

namespace Mode

/-- Reverse the mode only when taking inverse steps. -/
noncomputable def orient : Bool → Mode → Mode
  | true, m => m
  | false, m => m.rev

variable {m : Mode} {b : Bool} {f : Motion}

@[simp] theorem orient_orient (m : Mode) (b : Bool) :
    orient b (orient b m) = m := by cases b <;> simp [orient]

@[simp] theorem orient_region (m : Mode) (b : Bool) (x : V) :
    (orient b m).region x = m.region x := by cases b <;> simp [orient]

theorem act_mem (h : f ∈ m.permits) (b : Bool) : act b f ∈ (orient b m).permits := by
  cases b
  · exact rev_mem h
  · exact h

end Mode

@[simp] theorem act_act (b : Bool) (f : Motion) : act b (act b f) = f := by
  cases b <;> simp

theorem fits_of_eval {f : Motion} {T : Table} (b : Bool)
    (h : ∀ p ∈ T, act b f (endpoint b p) = endpoint (!b) p) : Fits f T := by
  cases b
  · intro p hp
    have e : f⁻¹ p.2 = p.1 := h _ hp
    rw [← e, Motion.apply_inv]
  · exact h

end TopologyByExample.VerticalBernstein
