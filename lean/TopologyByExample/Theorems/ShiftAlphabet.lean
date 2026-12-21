/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.GroupTheory.Perm.Support
public import Mathlib.Basic.Denumerable

/-!
# Conditional permutations of doubly infinite words

A permutation at a coordinate acts only on words whose higher letters are
all in negative rows. Two alphabet permutations will give the commuting
and diagonal conjugates of the group generated below that coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Equiv

namespace TopologyByExample.Copies.Gates

/-- Each row of the alphabet contains countably infinitely many letters. -/
abbrev Letter := ℤ × ℕ

/-- The set of doubly infinite words. -/
abbrev Ω := ℤ → Letter

/-- Pair the negative rows with row zero. -/
def pairing : {c : Letter // c.1 < 0} ≃ {c : Letter // c.1 = 0} := by
  have : Infinite {c : Letter // c.1 < 0} :=
    Infinite.of_injective (fun n : ℕ ↦ ⟨(-1, n), by simp⟩)
      fun _ _ h ↦ congrArg (fun z ↦ z.val.2) h
  have : Infinite {c : Letter // c.1 = 0} :=
    Infinite.of_injective (fun n : ℕ ↦ ⟨(0, n), rfl⟩)
      fun _ _ h ↦ congrArg (fun z ↦ z.val.2) h
  exact nonempty_equiv_of_countable.some

/-- Exchange paired letters. -/
def flip (c : Letter) : Letter :=
  if h : c.1 < 0 then (pairing ⟨c, h⟩).val
  else if h : c.1 = 0 then (pairing.symm ⟨c, h⟩).val else c

theorem flip_flip (c : Letter) : flip (flip c) = c := by
  by_cases h : c.1 < 0
  · have he := (pairing ⟨c, h⟩).property
    rw [flip, flip, dite_eq_left h, dite_eq_right (not_lt_of_ge he.ge), dite_eq_left he]
    simp
  by_cases he : c.1 = 0
  · have hl := (pairing.symm ⟨c, he⟩).property
    rw [flip, flip, dite_eq_right h, dite_eq_left he, dite_eq_left hl]
    simp
  simp [flip, h, he]

/-- Interchange the negative rows with row zero, fixing the positive rows. -/
def u : Perm Letter := ⟨flip, flip, flip_flip, flip_flip⟩

theorem u_neg (c : Letter) : (u.symm c).1 < 0 ↔ c.1 = 0 := by
  change (flip c).1 < 0 ↔ _
  by_cases h : c.1 < 0
  · rw [flip, dite_eq_left h, (pairing ⟨c, h⟩).property]
    simp [h.ne]
  by_cases he : c.1 = 0
  · rw [flip, dite_eq_right h, dite_eq_left he]
    exact iff_of_true (pairing.symm ⟨c, he⟩).property he
  simp [flip, h, he]

/-- Raise the row number by one. -/
def v : Perm Letter where
  toFun c := (c.1 + 1, c.2)
  invFun c := (c.1 - 1, c.2)
  left_inv c := by simp
  right_inv c := by simp

theorem v_neg (c : Letter) : (v.symm c).1 < 0 ↔ c.1 ≤ 0 := by
  change c.1 - 1 < 0 ↔ _
  omega

/-- The condition for changing the letter at a given position. -/
def Active (i : ℤ) (x : Ω) : Prop := ∀ k : ℤ, i < k → (x k).1 < 0

open Classical in
/-- Apply a permutation at an active position. -/
def act (i : ℤ) (t : Perm Letter) (x : Ω) : Ω :=
  fun k ↦ if k = i ∧ Active i x then t (x k) else x k

private theorem act_active (i : ℤ) (t : Perm Letter) (x : Ω) :
    Active i (act i t x) ↔ Active i x := by
  unfold Active
  apply forall_congr'
  intro k
  by_cases h : i < k
  · simp [act, h.ne']
  · simp [h]

theorem act_cancel (i : ℤ) (t : Perm Letter) (x : Ω) :
    act i t.symm (act i t x) = x := by
  funext k
  rw [act]
  split
  · rename_i h
    rw [act]
    exact (congrArg t.symm (ite_eq_left ⟨h.1, (act_active i t x).mp h.2⟩)).trans
      (t.symm_apply_apply _)
  · rename_i h
    rw [act]
    exact ite_eq_right fun ha ↦ h ⟨ha.1, (act_active i t x).mpr ha.2⟩

/-- Act on a single letter when the higher coordinates permit it. -/
def gate (i : ℤ) (t : Perm Letter) : Perm Ω where
  toFun := act i t
  invFun := act i t.symm
  left_inv := act_cancel i t
  right_inv := act_cancel i t.symm

open Classical in
theorem gate_apply (i : ℤ) (t : Perm Letter) (x : Ω) (k : ℤ) :
    gate i t x k = if k = i ∧ Active i x then t (x k) else x k := rfl

theorem gate_inv (i : ℤ) (t : Perm Letter) : (gate i t)⁻¹ = gate i t.symm := rfl

theorem other (i : ℤ) (t : Perm Letter) (x : Ω) {k : ℤ} (h : k ≠ i) :
    gate i t x k = x k := by simp [gate_apply, h]

/-- Shift each letter one position to the right. -/
def s : Perm Ω where
  toFun x k := x (k - 1)
  invFun x k := x (k + 1)
  left_inv x := by funext k; simp
  right_inv x := by funext k; simp

private theorem shift_active (i : ℤ) (x : Ω) : Active (i + 1) (s x) ↔ Active i x := by
  constructor
  · intro h k hk
    simpa [s] using h (k + 1) (by omega)
  · intro h k hk
    exact h (k - 1) (by omega)

private theorem shift_gate (i : ℤ) (t : Perm Letter) :
    s * gate i t * s⁻¹ = gate (i + 1) t := by
  classical
  apply mul_inv_eq_of_eq_mul
  apply Equiv.ext
  intro x
  funext k
  change gate i t x (k - 1) = gate (i + 1) t (s x) k
  rw [gate_apply, gate_apply]
  have h : k - 1 = i ∧ Active i x ↔ k = i + 1 ∧ Active (i + 1) (s x) :=
    and_congr sub_eq_iff_eq_add (shift_active i x).symm
  exact ite_cond_congr (propext h)

/-- The row interchange at position i. -/
def a (i : ℤ) := gate i u

/-- The row increment at position i. -/
def b (i : ℤ) := gate i v

/-- All conditional permutations generated below i. -/
def L (i : ℤ) := Subgroup.closure {g | ∃ j : ℤ, j < i ∧ (g = a j ∨ g = b j)}

theorem shift_a (i : ℤ) : s * a i * s⁻¹ = a (i + 1) := shift_gate i u

theorem shift_b (i : ℤ) : s * b i * s⁻¹ = b (i + 1) := shift_gate i v

theorem a_ne : a 0 ≠ 1 := by
  let x : Ω := fun _ ↦ (-1, 0)
  have hx : Active 0 x := fun _ _ ↦ by decide
  intro h
  have he : u.symm (x 0) = x 0 := by
    change u (x 0) = x 0
    simpa [a, gate_apply, hx] using congrArg (fun p : Perm Ω ↦ p x 0) h
  have hn := u_neg (x 0)
  rw [he] at hn
  exact (by decide : (x 0).1 ≠ 0) (hn.mp (by decide))

theorem a_sq : a 0 * a 0 = 1 := by
  have h : (a 0)⁻¹ = a 0 := rfl
  exact h ▸ inv_mul_cancel (a 0)

end TopologyByExample.Copies.Gates
