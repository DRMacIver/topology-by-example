/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Orders

/-!
# Inverting two three-cycles at a time

Three commuting double transpositions suffice to invert any two of the
fifteen anchored cycles by one conjugation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Equiv.Perm Subgroup

namespace TopologyByExample.TriangleGroups

namespace Letters

/-- The fifteen letters besides the two anchors. -/
@[expose] def label (i : Fin 15) : Fin 17 := ⟨i.val + 2, by omega⟩

theorem distinct : Function.Injective label := by
  intro i j h
  exact Fin.ext (Nat.add_right_cancel (show i.val + 2 = j.val + 2 from congrArg Fin.val h))

theorem not_zero (i : Fin 15) : label i ≠ 0 := by revert i; decide

theorem not_one (i : Fin 15) : label i ≠ 1 := by revert i; decide

/-- The anchored three-cycles. -/
@[expose] def letter (i : Fin 15) := turn (0 : Fin 17) 1 (label i)

theorem letter_cycle (i : Fin 15) : IsThreeCycle (letter i) := by
  unfold letter turn
  rw [swap_comm 0]
  exact isThreeCycle_swap_mul_swap_same (by decide) (not_one i).symm (not_zero i).symm

theorem letter_cube (i : Fin 15) : letter i ^ 3 = 1 := by
  rw [← (letter_cycle i).orderOf, pow_orderOf_eq_one]

/-- The fifteen letters generate the common group. -/
theorem letter_generates {H : Subgroup (Perm (Fin 17))} (h : ∀ i, letter i ∈ H) : G ≤ H := by
  apply alternating_of_anchored (o := 0) (t := 1)
  intro k hk hk'
  let j : Fin 15 := ⟨k.val - 2, by omega⟩
  have hj : label j = k := by
    apply Fin.ext
    change k.val - 2 + 2 = k.val
    omega
  rw [← hj]
  exact h _

/-- The inverters use three disjoint pairs of auxiliary letters. -/
@[expose] def flip (k : Fin 3) : Perm (Fin 17) :=
  swap 0 1 * swap ⟨2 * k.val + 2, by omega⟩ ⟨2 * k.val + 3, by omega⟩

theorem flip_mem (k : Fin 3) : flip k ∈ G := by
  rw [mem_alternatingGroup, flip, map_mul, sign_swap (by decide),
    sign_swap (by intro h; have := congrArg Fin.val h; simp at this)]
  decide

theorem flip_commute (k l : Fin 3) : Commute (flip k) (flip l) := by
  apply Equiv.ext
  revert k l
  decide +kernel

/-- Each cycle has its preferred inverter. -/
@[expose] def choice (i : Fin 15) : Fin 3 := if i.val < 2 then 1 else 0

theorem inverts (i : Fin 15) {k : Fin 3} (h : k.val ≠ i.val / 2) :
    flip k * letter i * (flip k)⁻¹ = (letter i)⁻¹ := by
  apply Equiv.ext
  revert h k i
  decide +kernel

theorem choice_inverts (i : Fin 15) :
    flip (choice i) * letter i * (flip (choice i))⁻¹ = (letter i)⁻¹ :=
  inverts _ (by unfold choice; split <;> omega)

theorem common (i j : Fin 15) : ∃ k : Fin 3, k.val ≠ i.val / 2 ∧ k.val ≠ j.val / 2 := by
  by_cases h : i.val / 2 = 0 ∨ j.val / 2 = 0
  · by_cases h' : i.val / 2 = 1 ∨ j.val / 2 = 1
    · exact ⟨2, by omega⟩
    · exact ⟨1, by omega⟩
  · exact ⟨0, by omega⟩

end Letters

end TopologyByExample.TriangleGroups
