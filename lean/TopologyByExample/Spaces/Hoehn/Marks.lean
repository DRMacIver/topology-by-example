/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import Mathlib.Topology.UnitInterval
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Five-arm turning words

A version of the turning words of L. C. Hoehn, *A non-chainable plane continuum
with span zero*, Fund. Math. 211 (2011), §§2 and 4. Three arms form the cyclic
alphabet. Two further arms mark the two ends of a word. The number of checkpoints
increases with the stage, and all the turning depths are distinct.
Both end markers occur after the same number of cyclic turns when
read outward from the first and last checkpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

/-- Three cyclic arms and two end markers. -/
abbrev Arm := Fin 5

/-- The arm on which peak heights vary. -/
abbrev blue : Arm := 1

/-- The image of the outer end of every arm. -/
abbrev terminal : Arm := 4

/-- The image of the hub. -/
abbrev initial : Arm := 3

/-- A radial mark at radius `1 + t` on its specified arm. -/
structure Peak where
  /-- Arm bearing this mark. -/
  arm : Arm
  /-- Radial distance from the midpoint of the arm. -/
  t : ℝ
  pos : 0 < t
  le : t ≤ 1

/-- A mark at the very end of a ray. -/
def tip (d : Arm) : Peak := ⟨d, 1, zero_lt_one, le_rfl⟩

/-- The number of blocks between consecutive checkpoints at stage `n`. -/
def blocks (n : ℕ) := 2 * 2 ^ n

theorem blocks_pos (n : ℕ) : 0 < blocks n := by unfold blocks; positivity

/-- Tail parameters on the varying arm, increasing from one quarter to one in
equal increments. -/
def shade (n i : ℕ) : ℝ :=
  1 / 4 + 3 / 4 * ((min i (blocks n) : ℕ) : ℝ) / blocks n

theorem shade_pos (n i : ℕ) : 0 < shade n i := by unfold shade; positivity

theorem shade_le (n i : ℕ) : shade n i ≤ 1 := by
  have hp : (0 : ℝ) < blocks n := by exact_mod_cast blocks_pos n
  have hi : (min i (blocks n) : ℝ) ≤ blocks n := min_le_right _ _
  unfold shade
  rw [Nat.cast_min]
  field_simp
  linarith

theorem shade_zero (n : ℕ) : shade n 0 = 1 / 4 := by simp [shade]

theorem shade_half (n : ℕ) : shade n (2 ^ n) = 5 / 8 := by
  have h : 2 ^ n ≤ blocks n := by unfold blocks; omega
  have hp : (0 : ℝ) < (2 : ℕ) ^ n := by positivity
  rw [shade, min_eq_left h, blocks]
  push_cast
  field_simp
  ring

theorem shade_last (n : ℕ) : shade n (blocks n) = 1 := by
  have hp : (0 : ℝ) < blocks n := by exact_mod_cast blocks_pos n
  rw [shade, min_self]
  field_simp
  ring

theorem shade_step {n i : ℕ} (h : i < blocks n) :
    |shade n (i + 1) - shade n i| ≤ 1 / (blocks n : ℝ) := by
  have hp : (0 : ℝ) < blocks n := by exact_mod_cast blocks_pos n
  simp only [shade, min_eq_left (Nat.succ_le_of_lt h), min_eq_left h.le, Nat.cast_succ]
  rw [abs_le]
  constructor <;> field_simp <;> linarith

/-- The arm sequence repeated along every straight part of a block. -/
def cyclic (k : ℕ) : Arm := ⟨k % 3, by omega⟩

@[simp] theorem cyclic_zero : cyclic 0 = 0 := rfl
@[simp] theorem cyclic_one : cyclic 1 = blue := rfl

theorem cyclic_next (j : ℕ) : cyclic j ≠ cyclic (j + 1) := by
  simp only [cyclic, ne_eq, Fin.mk.injEq]
  omega

theorem cyclic_skip (j : ℕ) : cyclic j ≠ cyclic (j + 2) := by
  simp only [cyclic, ne_eq, Fin.mk.injEq]
  omega

theorem cyclic_ne_initial (j : ℕ) : cyclic j ≠ initial := by
  intro h
  have h' : j % 3 = 3 := congrArg Fin.val h
  omega

theorem cyclic_ne_terminal (j : ℕ) : cyclic j ≠ terminal := by
  intro h
  have h' : j % 3 = 4 := congrArg Fin.val h
  omega

/-- A stem starting at checkpoint `i`, read outwards in either direction. -/
def stem (n i k : ℕ) : Peak :=
  if k = 1 then ⟨blue, shade n i, shade_pos n i, shade_le n i⟩ else tip (cyclic k)

@[simp] theorem stem_arm (n i k : ℕ) : (stem n i k).arm = cyclic k := by
  by_cases h : k = 1 <;> simp [stem, tip, h]

@[simp] theorem stem_one (n i : ℕ) : (stem n i 1).t = shade n i := by simp [stem]

theorem stem_full {n i k : ℕ} (h : k ≠ 1) : stem n i k = tip (cyclic k) := ite_eq_right h

/-- Number of outer marks in each half of block `i`, excluding the checkpoint. -/
def depth (n : ℕ) (d : Arm) (i : ℕ) := 6 * (blocks n - i) + d.val + 1

/-- Distance from the first terminal mark to checkpoint zero. -/
def lead (n : ℕ) := 6 * blocks n + 9

variable {n i j : ℕ} {d e : Arm}

theorem depth_lower (d : Arm) (h : i < blocks n) : 7 ≤ depth n d i := by
  unfold depth
  omega

theorem depth_lt_lead (n : ℕ) (d : Arm) (i : ℕ) : depth n d i + 1 < lead n := by
  unfold depth lead
  omega

theorem depth_decreases (d e : Arm) (h : i < blocks n) : depth n e (i + 1) < depth n d i := by
  unfold depth
  omega

theorem depth_injective (h : depth n d i = depth n e j) : d = e := by
  unfold depth at h
  ext
  omega

/-- The index of checkpoint `i` in the word on arm `d`. -/
def check (n : ℕ) (d : Arm) : ℕ → ℕ
  | 0 => lead n
  | i + 1 => check n d i + 2 * depth n d i

@[simp] theorem check_zero (n : ℕ) (d : Arm) : check n d 0 = lead n := rfl

theorem check_succ (n : ℕ) (d : Arm) (i : ℕ) :
    check n d (i + 1) = check n d i + 2 * depth n d i := rfl

theorem check_strict (n : ℕ) (d : Arm) : StrictMono (check n d) := by
  apply strictMono_nat_of_lt_succ
  intro i
  rw [check_succ, depth]
  omega

theorem lead_le_check (n : ℕ) (d : Arm) (i : ℕ) : lead n ≤ check n d i :=
  (check_strict n d).monotone (Nat.zero_le i)

/-- The top index of a full word, including its final marker at the hub. -/
def last (n : ℕ) (d : Arm) := check n d (blocks n) + lead n

theorem check_lt_last (d : Arm) (h : i ≤ blocks n) : check n d i < last n d :=
  lt_of_le_of_lt ((check_strict _ _).monotone h) (Nat.lt_add_of_pos_right (by unfold lead; omega))

theorem lead_lt_last (n : ℕ) (d : Arm) : lead n < last n d := check_lt_last d (Nat.zero_le _)

theorem last_large (n : ℕ) (d : Arm) : 8 < last n d := by
  have := lead_lt_last n d
  unfold lead at this
  omega

end TopologyByExample.Hoehn
