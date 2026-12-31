/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Angle

/-!
# The centralizer of the rotation on seventeen letters

The fifth and eleventh powers act on disjoint cycles of lengths
eleven and five. A commuting permutation is fixed by its values
at the initial points of these two cycles. Independent powers
realise every such pair of values.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Subgroup

namespace TopologyByExample.TriangleGroups.Marked

open Signature

theorem turn_eq : turn = (Letters.a * Letters.b)⁻¹ := by
  rw [turn, rot_two, map_inv, map_mul, Letters.Realizes.left, Letters.Realizes.right]

theorem turn_fixed : ∀ x, turn x = x ↔ x = 11 := by rw [turn_eq]; decide +kernel

private theorem cycles : ∀ x : Fin 17, x = 11 ∨ (∃ i : Fin 11, (turn ^ i.val) 0 = x) ∨
    ∃ j : Fin 5, (turn ^ j.val) 3 = x := by rw [turn_eq]; decide +kernel

private theorem long_cycle : ∀ x, (turn ^ 5) x ≠ x →
    ∃ i : Fin 11, ((turn ^ 5) ^ i.val) 0 = x := by rw [turn_eq]; decide +kernel

private theorem short_cycle : ∀ x, (turn ^ 11) x ≠ x →
    ∃ j : Fin 5, ((turn ^ 11) ^ j.val) 3 = x := by rw [turn_eq]; decide +kernel

private theorem shift_power {u : Perm (Fin 17)} (h : Commute u turn) (i : ℕ) (x) :
    u ((turn ^ i) x) = (turn ^ i) (u x) := DFunLike.congr_fun (h.pow_right i).eq x

private theorem preserves {u : Perm (Fin 17)} (h : Commute u turn) : u 11 = 11 := by
  apply (turn_fixed _).mp
  have he : u (turn 11) = turn (u 11) := DFunLike.congr_fun h.eq 11
  rw [(turn_fixed 11).mpr rfl] at he
  exact he.symm

private theorem agree {u v : Perm (Fin 17)} (h : Commute u turn) (k : Commute v turn)
    (e : u 0 = v 0) (f : u 3 = v 3) : u = v := by
  apply Equiv.ext
  intro x
  rcases cycles x with rfl | ⟨i, rfl⟩ | ⟨j, rfl⟩
  · exact (preserves h).trans (preserves k).symm
  · rw [shift_power h, shift_power k, e]
  · rw [shift_power h, shift_power k, f]

private theorem fixed_pow {u : Perm (Fin 17)} {x} (h : u x = x) (n : ℕ) :
    (u ^ n) x = x := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ', Perm.mul_apply, ih, h]

theorem centralizes {u : Perm (Fin 17)} (h : Commute u turn) : u ∈ zpowers turn := by
  have ne (m : ℕ) (x) (hx : (turn ^ m) x ≠ x) : (turn ^ m) (u x) ≠ u x :=
    fun he ↦ hx (u.injective ((shift_power h m x).trans he))
  obtain ⟨i, hi⟩ := long_cycle _ (ne 5 0 (by rw [turn_eq]; decide +kernel))
  obtain ⟨j, hj⟩ := short_cycle _ (ne 11 3 (by rw [turn_eq]; decide +kernel))
  let a := (turn ^ 5) ^ i.val
  let b := (turn ^ 11) ^ j.val
  have ha : a 3 = 3 := fixed_pow (by rw [turn_eq]; decide +kernel) _
  have hb : b 0 = 0 := fixed_pow (by rw [turn_eq]; decide +kernel) _
  have hc : Commute a turn := ((Commute.refl turn).pow_left 5).pow_left _
  have hd : Commute b turn := ((Commute.refl turn).pow_left 11).pow_left _
  have he : a * b = u := by
    refine agree (hc.mul_left hd) h ?_ ?_
    · rw [Perm.mul_apply, hb]; exact hi
    · rw [show a * b = b * a from ((hc.pow_right 11).pow_right _).eq, Perm.mul_apply, ha]
      exact hj
  rw [← he]
  exact mul_mem (pow_mem (pow_mem (mem_zpowers turn) 5) _)
    (pow_mem (pow_mem (mem_zpowers turn) 11) _)

end TopologyByExample.TriangleGroups.Marked
