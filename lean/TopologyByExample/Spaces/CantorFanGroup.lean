/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CantorFanOrbits

/-!
# Squaring on each arm

The simultaneous squaring map has infinite order and does not commute
with its conjugate on the interval by the map t ↦ 1 - t.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.CantorFan

open HomeoGroups (unitIntervalPow)

/-- Squaring and its conjugate by reflection. -/
def square : I ≃ₜ I := unitIntervalPow 2 (by norm_num)

/-- Reflection conjugates squaring to the map t ↦ 1 - (1 - t)². -/
def other : I ≃ₜ I := (symmHomeomorph.trans square).trans symmHomeomorph

theorem square_val (t : I) : (square t).val = t.val ^ 2 := by
  change t.val ^ (2 : ℝ) = _
  norm_cast

theorem other_val (t : I) : (other t).val = 1 - (1 - t.val) ^ 2 := by
  change 1 - (square (σ t)).val = _
  rw [square_val, coe_symm_eq]

theorem square_zero : square 0 = 0 := power_zero _ _
theorem square_one : square 1 = 1 := power_one _ _

theorem other_zero : other 0 = 0 := by
  apply Subtype.ext
  norm_num [other_val]

theorem other_one : other 1 = 1 := by
  apply Subtype.ext
  norm_num [other_val]

variable (J : Type) (s : Bool)

/-- Squaring simultaneously on all arms. -/
def down := (transform J s (fun _ ↦ false) square square_zero square_one).act

/-- The reflected squaring map simultaneously on all arms. -/
def up := (transform J s (fun _ ↦ false) other other_zero other_one).act

theorem down_axis (t : I) : down J s (axis J s t) = axis J s (square t) :=
  transform_axis J s _ _ _ _ t

theorem up_axis (t : I) : up J s (axis J s t) = axis J s (other t) :=
  transform_axis J s _ _ _ _ t

theorem nonabelian : ¬AbelianHomeomorphismGroup (Space J s) := by
  intro h
  have he := DFunLike.congr_fun (h.out (down J s) (up J s)) (axis J s middle)
  rw [Homeomorph.trans_apply, Homeomorph.trans_apply, down_axis, up_axis, up_axis, down_axis] at he
  have ht : other (square middle) = square (other middle) := congrArg (height J s) he
  have hc := congrArg Subtype.val ht
  norm_num [other_val, square_val, middle] at hc

theorem nontorsion : ¬TorsionHomeomorphismGroup (Space J s) := by
  intro h
  obtain ⟨n, hn, he⟩ := h.out (down J s)
  let z := axis J s middle
  have small (k : ℕ) : ∃ t : I, t.val ≤ 1 / 4 ∧ (down J s)^[k+1] z = axis J s t := by
    induction k with
    | zero =>
      exact ⟨square middle, by norm_num [square_val, middle], down_axis J s middle⟩
    | succ k ih =>
      obtain ⟨t, ht, hx⟩ := ih
      refine ⟨square t, ?_, ?_⟩
      · rw [square_val]
        nlinarith [t.property.1]
      rw [iterate_succ_apply', hx, down_axis]
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  obtain ⟨t, ht, hx⟩ := small k
  rw [he] at hx
  have hm : middle = t := congrArg (height J s) hx
  rw [← hm] at ht
  norm_num [middle] at ht

end TopologyByExample.CantorFan
