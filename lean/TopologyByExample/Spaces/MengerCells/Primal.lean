/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MengerCells.Thirds

/-!
# Retained ternary cubes of the Menger curve

Index a cube by its lower corner in the scaled integer grid. A retained cube has at most
one middle digit in every position, read from the least significant digit upwards.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.MengerCells

open MengerCurve

/-- Integer coordinates in the ternary grid. -/
abbrev Grid := Fin 3 → ℕ

/-- The digit in the given position, counted from the right, is a one. -/
def gap : ℕ → ℕ → Prop
  | 0, m => m % 3 = 1
  | k + 1, m => gap k (m / 3)

/-- A retained cube in the ternary subdivision of depth `n`. -/
structure Valid (n : ℕ) (u : Grid) : Prop where
  /-- The lower corner lies in the grid. -/
  bounds : ∀ i, u i < 3 ^ n
  /-- Every digit position satisfies the exclusion rule. -/
  legal : ∀ k < n, ∀ i j, i ≠ j → ¬(gap k (u i) ∧ gap k (u j))

/-- Append one ternary digit in each coordinate. -/
def child (u : Grid) (d : Digit) : Grid := fun i ↦ 3 * u i + (d.val i).val

/-- The affine map to the cube with the given index. -/
def place (n : ℕ) (u : Grid) (x : Ambient) : Ambient :=
  fun i ↦ (u i + x i) / 3 ^ n

/-- Composing the grid map with one step appends the corresponding digits. -/
theorem place_step (n : ℕ) (u : Grid) (d : Digit) (x : Ambient) :
    place n u (step d x) = place (n + 1) (child u d) x := by
  funext i
  unfold place step child
  push_cast
  rw [pow_succ]
  ring

variable {n : ℕ} {u : Grid}

/-- The whole initial cube is retained. -/
theorem valid_zero : Valid 0 0 :=
  ⟨fun _ ↦ by simp, fun k h ↦ (Nat.not_lt_zero k h).elim⟩

/-- Retention is preserved by taking a legal child. -/
theorem Valid.child (hu : Valid n u) (d : Digit) : Valid (n + 1) (child u d) := by
  constructor
  · intro i
    unfold MengerCells.child
    rw [pow_succ]
    have := hu.bounds i
    omega
  · intro k hk i j hij h
    unfold MengerCells.child at h
    cases k with
    | zero =>
      rw [gap, gap] at h
      obtain ⟨l, hl⟩ := d.property
      have hi : d.val i = 1 := Fin.ext (by simp; omega)
      have hj : d.val j = 1 := Fin.ext (by simp; omega)
      by_cases he : i = l
      · exact hl j (he ▸ hij.symm) hj
      exact hl i he hi
    | succ k =>
      rw [gap, gap, show (3 * u i + (d.val i).val) / 3 = u i by omega,
        show (3 * u j + (d.val j).val) / 3 = u j by omega] at h
      exact hu.legal k (by omega) i j hij h

/-- Every retained cube at a positive level has a retained parent and a legal last digit. -/
theorem Valid.split (hu : Valid (n + 1) u) :
    ∃ (v : Grid) (d : Digit), Valid n v ∧ u = MengerCells.child v d := by
  let v : Grid := fun i ↦ u i / 3
  let d (i : Fin 3) : Fin 3 := ⟨u i % 3, by omega⟩
  have hd := legal_digit d fun i j hij h ↦ hu.legal 0 (by omega) i j hij
    ⟨congrArg Fin.val h.1, congrArg Fin.val h.2⟩
  refine ⟨v, ⟨d, hd⟩, ⟨?_, ?_⟩, ?_⟩
  · intro i
    have h := hu.bounds i
    rw [pow_succ] at h
    unfold v
    omega
  · intro k hk i j hij h
    exact hu.legal (k + 1) (by omega) i j hij h
  · funext i
    change u i = 3 * (u i / 3) + u i % 3
    omega

/-- A retained cube contains an affine copy of the entire Menger curve. -/
theorem Valid.place_mem (hu : Valid n u) {x : Ambient} (hx : x ∈ carrier) :
    place n u x ∈ carrier := by
  induction n generalizing x u with
  | zero =>
    have he : u = 0 := funext fun i ↦ Nat.eq_zero_of_le_zero (by
      have h := hu.bounds i
      simpa using h)
    rw [he, show place 0 0 x = x by funext i; simp [place]]
    exact hx
  | succ n ih =>
    obtain ⟨v, d, hv, rfl⟩ := hu.split
    rw [← place_step]
    exact ih hv (step_mem d hx)

/-- The curve is covered by its retained cubes at every level. -/
theorem cover (n : ℕ) {x : Ambient} (hx : x ∈ carrier) :
    ∃ (u : Grid) (y : Ambient), Valid n u ∧ y ∈ carrier ∧ place n u y = x := by
  induction n with
  | zero => exact ⟨0, x, valid_zero, hx, by funext i; simp [place]⟩
  | succ n ih =>
    obtain ⟨u, y, hu, hy, rfl⟩ := ih
    rw [self_similar] at hy
    obtain ⟨d, z, hz, rfl⟩ := mem_iUnion.mp hy
    exact ⟨_, z, hu.child d, hz, (place_step n u d z).symm⟩

end TopologyByExample.MengerCells
