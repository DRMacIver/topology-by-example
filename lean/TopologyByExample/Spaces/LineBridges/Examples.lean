/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Actions
public import TopologyByExample.Spaces.LineBridges.Offsets
public import TopologyByExample.Theorems.LineBridges.CompactOpen
import Mathlib.Tactic.NormNum

/-!
# One-sided and rational translates of the bridges

For the nonnegative integer multiples of the basic displacement
the enlarged space is rigid, yet shifting forward by one row has
no fixed point. Using all rational multiples gives a free action.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Example

/-- One-sided offsets. -/
def natural : Pattern ℕ := Pattern.scaled (Nat.cast_injective (R := ℚ))

/-- All rational multiples of the basic displacement. -/
def periodic : Pattern ℚ := Pattern.scaled injective_id

/-- The line with rows of bridges at the nonnegative integer multiples of √2. -/
abbrev RigidLine := natural.Space

/-- The line with rows of bridges at all rational multiples of √2. -/
abbrev PeriodicLine := periodic.Space

/-- The line embeds in the space, so there are at least two points. -/
instance nontrivial {I : Type} (P : Pattern I) : Nontrivial P.Space :=
  P.rows.base_injective.nontrivial

theorem natural_offset (n : ℕ) : natural.offset n = √2 * n := by
  rw [natural, Pattern.scaled_offset, Rat.cast_natCast]

theorem basic_positive : 0 < √(2 : ℝ) := Real.sqrt_pos_of_pos (by norm_num)

theorem rigid : RigidSpace RigidLine := by
  apply natural.rigid_of_least 0
  intro n
  rw [natural_offset, natural_offset, Nat.cast_zero, mul_zero]
  exact mul_nonneg basic_positive.le (Nat.cast_nonneg _)

theorem forward (n : ℕ) : natural.offset (n + 1) = √2 + natural.offset n := by
  rw [natural_offset, natural_offset, Nat.cast_add, Nat.cast_one, mul_add, mul_one, add_comm]

theorem no_fixed : ¬ FixedPointProperty RigidLine :=
  natural.not_fixed (u := fun n ↦ n + 1) forward basic_positive.ne'

theorem natural_jumps : natural.JumpsAcross :=
  Pattern.jumps (Pattern.irrational_offsets (Nat.cast_injective (R := ℚ)))

theorem periodic_jumps : periodic.JumpsAcross :=
  Pattern.jumps (Pattern.irrational_offsets (injective_id (α := ℚ)))

theorem periodic_offset (r : ℚ) : periodic.offset r = √2 * (r : ℝ) := rfl

end Example

end TopologyByExample.LineBridges
