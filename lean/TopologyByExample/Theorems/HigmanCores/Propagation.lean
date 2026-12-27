/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Image

/-!
# Checked propagation along a sparse list of arcs

The source and target relations may have different cardinalities.
Two tables describe the possible images in the two orientations.
Consecutive arc instructions narrow domains but retain every map
respecting those tables.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.MapSearch

namespace Arc

/-- Packed relations on source and target. Targets use predecessor masks
with two padding bits per row. -/
structure Frame where
  /-- Number of source vertices. -/
  n : ℕ
  /-- Number of target vertices. -/
  m : ℕ
  /-- Source comparisons, stored by upper endpoint. -/
  source : ℕ
  /-- Allowed target predecessors. -/
  lower : ℕ
  /-- Allowed target successors. -/
  upper : ℕ

namespace Frame

variable (P : Frame)

/-- A map respecting every recorded comparison in both orientations. -/
structure Valid (f : ℕ → ℕ) : Prop where
  lt : ∀ x < P.n, f x < P.m
  rel : ∀ x < P.n, ∀ y < P.n, (blk P.n P.source y).testBit x = true →
    (blk (P.m + 2) P.lower (f y)).testBit (f x) = true ∧
      (blk (P.m + 2) P.upper (f x)).testBit (f y) = true

/-- Every image is admitted by the indicated state. -/
def Allows (D : ℕ) (f : ℕ → ℕ) : Prop :=
  ∀ x < P.n, (blk P.m D x).testBit (f x) = true

/-- Intersect the domain of `y` with the image of the domain of `x`. -/
def arc (D x y : ℕ) (reverse : Bool) : ℕ :=
  if Nat.blt x P.n && Nat.blt y P.n &&
      (if reverse then bit (blk P.n P.source x) y else bit (blk P.n P.source y) x) then
    andBlk P.m D y (image P.m (if reverse then P.upper else P.lower) (blk P.m D x))
  else D

/-- The low and high nine-bit indices give the source and destination,
and the next bit chooses the orientation. -/
def step (D t : ℕ) : ℕ :=
  P.arc D (Nat.mod t 512) (Nat.mod (Nat.shiftRight t 9) 512) (bit t 18)

/-- Execute k packed 19-bit instructions. -/
def path : ℕ → ℕ → ℕ → ℕ
  | 0, _, D => D
  | k + 1, t, D => path k (Nat.shiftRight t 19) (P.step D t)

variable {P} {f : ℕ → ℕ} {D : ℕ}

theorem Allows.narrow (hd : P.Allows D f) (x a : ℕ)
    (h : x < P.n → a.testBit (f x) = true) : P.Allows (andBlk P.m D x a) f := by
  intro i hi
  rw [andBlk, blk_setBlk (m := Nat.land (blk P.m D x) a)
    (Nat.lt_of_le_of_lt Nat.and_le_left (blk_lt _ _ _))]
  split
  · subst i
    change (blk P.m D x &&& a).testBit (f x) = _
    rw [Nat.testBit_and, hd _ hi, h hi, Bool.true_and]
  exact hd i hi

theorem Allows.arc (hd : P.Allows D f) (hf : P.Valid f) (x y : ℕ) (r : Bool) :
    P.Allows (P.arc D x y r) f := by
  cases r <;> simp only [Frame.arc, Bool.false_eq_true, ↓reduceIte] <;> split
  · rename_i h
    simp only [Bool.and_eq_true, Nat.blt_eq, bit_eq] at h
    obtain ⟨⟨hx, hy⟩, he⟩ := h
    exact hd.narrow _ _ fun _ ↦ image_bit (blk_lt _ _ _) (hf.lt _ hy)
      (hd x hx) (hf.rel _ hx _ hy he).1
  · exact hd
  · rename_i h
    simp only [Bool.and_eq_true, Nat.blt_eq, bit_eq] at h
    obtain ⟨⟨hx, hy⟩, he⟩ := h
    exact hd.narrow _ _ fun _ ↦ image_bit (blk_lt _ _ _) (hf.lt _ hy)
      (hd x hx) (hf.rel _ hy _ hx he).2
  exact hd

theorem Allows.path (hd : P.Allows D f) (hf : P.Valid f) (k t : ℕ) :
    P.Allows (P.path k t D) f := by
  induction k generalizing D t with
  | zero => exact hd
  | succ k ih => exact ih (hd.arc hf _ _ _) _

end Frame

end Arc

end TopologyByExample.FinitePoset.MapSearch
