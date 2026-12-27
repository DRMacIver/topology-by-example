/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Blocks
public import TopologyByExample.Slices.FiniteT0.BundlePart04

/-!
# Propagating allowed images of finite orders

Convert the source order and the two image relations to masks. A
fixed-point-free order map has only incomparable images, so emptying
one of the corresponding domains proves the fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.MapSearch

namespace Arc

theorem incomparable {X : Type*} [PartialOrder X] [Finite X] {f : X → X}
    (hf : Monotone f) (hn : ∀ x, f x ≠ x) (x : X) : ¬x ≤ f x ∧ ¬f x ≤ x := by
  constructor <;> intro h
  · obtain ⟨y, hy⟩ := Problem.exists_fixed_of_le_apply hf h
    exact hn y hy
  obtain ⟨y, hy⟩ := Problem.exists_fixed_of_apply_le hf h
  exact hn y hy

/-- A propagation problem with the order code as source. -/
def frame (c : Code) (m L U : ℕ) : Frame :=
  ⟨c.n, m, buildState c.n c.row c.n, L, U⟩

/-- Extend an assignment arbitrarily outside the code. -/
def assign {c : Code} (g : c.Space → ℕ) (n : ℕ) : ℕ :=
  if h : n < c.n then g ⟨n, h⟩ else 0

variable {c : Code} {m L U : ℕ} {g : c.Space → ℕ}

theorem valid (h : ∀ x, g x < m) (hr : ∀ x y, x ≤ y →
    (blk (m + 2) L (g y)).testBit (g x) = true ∧
      (blk (m + 2) U (g x)).testBit (g y) = true) :
    (frame c m L U).Valid (assign g) := by
  constructor
  · intro x hx
    change x < c.n at hx
    rw [assign, dite_eq_left hx]
    exact h _
  intro x hx y hy e
  change x < c.n at hx
  change y < c.n at hy
  change (blk c.n (buildState c.n c.row c.n) y).testBit x = true at e
  rw [testBit_blk_buildState, decide_eq_true hx, decide_eq_true hy] at e
  rw [assign, assign, dite_eq_left hx, dite_eq_left hy]
  exact hr ⟨x, hx⟩ ⟨y, hy⟩ e

theorem allows {D : ℕ} (h : ∀ x, (blk m D x.val).testBit (g x) = true) :
    (frame c m L U).Allows D (assign g) := by
  intro x hx
  change x < c.n at hx
  rw [assign, dite_eq_left hx]
  exact h ⟨x, hx⟩

/-- The frame for self-maps, with both orientations of the order. -/
def self (c : Code) : Frame :=
  frame c c.n (buildState (c.n + 2) c.row c.n) (buildState (c.n + 2) c.up c.n)

/-- Initial state assigning the incomparable images to every vertex. -/
def start (c : Code) : ℕ :=
  buildState c.n (fun x ↦ diff (full c.n) (Nat.lor (c.row x) (c.up x))) c.n

theorem valid_self {f : c.Space → c.Space} (hf : Monotone f) :
    (self c).Valid (assign (fun x ↦ (f x).val)) := by
  apply valid (fun x ↦ (f x).lt)
  intro x y h
  have hx := (f x).lt
  have hy := (f y).lt
  simp only [testBit_blk_buildState, decide_eq_true hx, decide_eq_true hy,
    decide_eq_true (by omega : (f x).val < c.n + 2),
    decide_eq_true (by omega : (f y).val < c.n + 2), Bool.true_and]
  exact ⟨Code.le_iff_testBit.mp (hf h), Code.testBit_up_iff_le.mpr (hf h)⟩

theorem allows_self {f : c.Space → c.Space} (hf : Monotone f) (hn : ∀ x, f x ≠ x) :
    (self c).Allows (start c) (assign (fun x ↦ (f x).val)) := by
  apply allows
  intro x
  obtain ⟨hl, hr⟩ := incomparable hf hn x
  rw [start, testBit_blk_buildState, decide_eq_true x.lt, decide_eq_true (f x).lt,
    Bool.true_and, Bool.true_and, testBit_diff, testBit_full, decide_eq_true (f x).lt,
    Bool.true_and]
  change (!((c.row x.val ||| c.up x.val).testBit (f x).val)) = true
  rw [Nat.testBit_or, Bool.not_eq_true', Bool.or_eq_false_iff]
  exact ⟨Bool.eq_false_iff.mpr (mt Code.le_iff_testBit.mpr hr),
    Bool.eq_false_iff.mpr (mt Code.testBit_up_iff_le.mp hl)⟩

theorem fixed_of_run (c : Code) (bs : List Frame.Block) (z : ℕ) (hz : z < c.n)
    (h : blk c.n ((self c).blocks (start c) bs) z = 0) : OrderFixedPointProperty c.Space := by
  intro f hf
  by_contra! hn
  exact ((allows_self hf hn).blocks (valid_self hf) bs).nonempty hz h

end Arc

end TopologyByExample.FinitePoset.MapSearch
