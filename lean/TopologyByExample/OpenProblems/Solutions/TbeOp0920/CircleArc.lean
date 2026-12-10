/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.Topology.UnitInterval
import Mathlib.Tactic

/-!
# An oriented arc in the torus

The second endpoint winds once around the circle. The first travels over a proper closed arc.
The forward differences of the endpoints stay strictly between zero and half a turn.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0920

/-- The first endpoint, lifted to an interval inside the open unit interval. -/
noncomputable def red (t : unitInterval) : AddCircle (1 : ℝ) := ↑(1 / 16 + 7 * t.val / 8 : ℝ)

/-- The second endpoint traverses a full turn. -/
noncomputable def blue (t : unitInterval) : AddCircle (1 : ℝ) := ↑(5 / 16 + t.val : ℝ)

/-- Continuity of the shorter coordinate arc. -/
theorem continuous_red : Continuous red := by
  unfold red
  fun_prop

/-- Continuity of the coordinate that traverses the circle. -/
theorem continuous_blue : Continuous blue := by
  unfold blue
  fun_prop

/-- The shorter coordinate arc avoids the point at the cut. -/
theorem red_ne_zero (t : unitInterval) : red t ≠ 0 := by
  have ht := t.property
  intro he
  have ha : (1 / 16 + 7 * t.val / 8 : ℝ) ∈ Ico 0 (0 + 1) := by
    constructor <;> linarith [ht.1, ht.2]
  have hz : (0 : ℝ) ∈ Ico 0 (0 + 1) := by simp
  have := (AddCircle.coe_eq_coe_iff_of_mem_Ico ha hz).mp he
  linarith [ht.1]

/-- The longer coordinate visits every point of the circle. -/
theorem surjective_blue : Function.Surjective blue := by
  intro x
  let z := x - (↑(5 / 16 : ℝ) : AddCircle (1 : ℝ))
  let u := AddCircle.equivIco (1 : ℝ) 0 z
  have hu := u.property
  refine ⟨⟨u.val, hu.1, by linarith [hu.2]⟩, ?_⟩
  change (↑(5 / 16 + u.val : ℝ) : AddCircle (1 : ℝ)) = x
  rw [AddCircle.coe_add, show (↑u.val : AddCircle (1 : ℝ)) = z from AddCircle.coe_equivIco]
  dsimp [z]
  abel

private theorem displacement (t : unitInterval) :
    blue t - red t = (↑(1 / 4 + t.val / 8 : ℝ) : AddCircle (1 : ℝ)) := by
  rw [blue, red, ← AddCircle.coe_sub]
  congr 1
  ring

private theorem displacement_sum_ne_zero (s t : unitInterval) :
    (blue s - red s) + (blue t - red t) ≠ 0 := by
  rw [displacement, displacement, ← AddCircle.coe_add]
  intro he
  have ha : (1 / 4 + s.val / 8 + (1 / 4 + t.val / 8) : ℝ) ∈ Ico 0 (0 + 1) := by
    constructor <;> linarith [s.property.1, s.property.2, t.property.1, t.property.2]
  have hz : (0 : ℝ) ∈ Ico 0 (0 + 1) := by simp
  have := (AddCircle.coe_eq_coe_iff_of_mem_Ico ha hz).mp he
  linarith [s.property.1, t.property.1]

/-- Reversing either pair never gives another pair from the same arc. -/
theorem no_swap (s t : unitInterval) : ¬(red s = blue t ∧ blue s = red t) := by
  rintro ⟨hs, ht⟩
  apply displacement_sum_ne_zero s t
  rw [hs, ht]
  abel

/-- The endpoints of each pair are distinct. -/
theorem red_ne_blue (t : unitInterval) : red t ≠ blue t := fun h => no_swap t t ⟨h, h.symm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0920
