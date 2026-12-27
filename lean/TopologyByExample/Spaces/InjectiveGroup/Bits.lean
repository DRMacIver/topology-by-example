/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.GroupTopology
import Mathlib.Tactic.Linarith

/-!
# A sequence of events separated from their flipped versions

A control flipping one vertical bit tends to zero as its index tends to
infinity. It sends the corresponding event to its complement and fixes all
the other bit events.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

open UniformSpace
noncomputable section

variable (B : Base)

/-- Whether the bit at index `n` is true. -/
def test (n : ℕ) : Event B.extend :=
  Event.ofTest (fun x ↦ (x.2 n).1) (n + 1)
    fun _ _ _ h ↦ congrArg Prod.fst (h n (Nat.lt_succ_self n))

/-- Simple controls for an unconditional flip of the specified bit. -/
def switchAt (n i : ℕ) : Event B :=
  if i = n then Event.ofTest (fun _ ↦ true) 0 (fun _ _ _ _ ↦ rfl) else 0

/-- The bit events in the completion. -/
def bitEvent (n : ℕ) : EventGroup B.extend := test B n

/-- Controls for flipping exactly one bit. -/
def toggle (n : ℕ) : Controls B := embed (switchAt B n)

theorem toggle_tendsto : Tendsto (toggle B) atTop (𝓝 0) := by
  refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop i] with n hn
  change (0 : EventGroup B) = (switchAt B n i : EventGroup B)
  rw [switchAt, ite_eq_right hn.ne, Completion.coe_zero]

theorem move_other {m n : ℕ} (hm : m ≠ n) :
    move (switchAt B n) (test B m) = test B m := by
  apply Event.ext
  rintro ⟨u, v⟩
  rw [bit_move]
  change (changeBit ((switchAt B n m).bit u) (v m)).1 = _
  rw [switchAt, ite_eq_right hm]
  rfl

theorem flip_dist (n : ℕ) : dist (act (toggle B n) (bitEvent B n)) (bitEvent B n) = 1 := by
  rw [toggle, bitEvent, act_embed, Completion.dist_eq, Event.dist_eq]
  refine Eq.trans ?_ (B.extend.total.const 1)
  apply B.extend.total.congr
  rintro ⟨u, v⟩
  have he : (move (switchAt B n) (test B n)).bit (u, v) ≠ (test B n).bit (u, v) := by
    rw [bit_move]
    change (changeBit ((switchAt B n n).bit u) (v n)).1 ≠ (v n).1
    rw [switchAt, ite_eq_left rfl]
    change (!(v n).1) ≠ (v n).1
    cases (v n).1 <;> decide
  exact ite_eq_right he

theorem flip_separated (n m : ℕ) :
    1 / 2 ≤ dist (act (toggle B n) (bitEvent B n)) (bitEvent B m) := by
  by_cases he : m = n
  · rw [he, flip_dist]
    norm_num
  have hm : act (toggle B n) (bitEvent B m) = bitEvent B m := by
    rw [toggle, bitEvent, act_embed, move_other B he]
  have hd := act_dist (toggle B n) (bitEvent B n) (bitEvent B m)
  rw [hm] at hd
  have ht := dist_triangle (act (toggle B n) (bitEvent B n)) (bitEvent B m) (bitEvent B n)
  rw [flip_dist, dist_comm (bitEvent B m)] at ht
  linarith only [ht, hd]

end
end TopologyByExample.InjectiveGroup
