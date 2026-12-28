/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Scales
public import Mathlib.Data.Finset.Card

/-!
# Finite certificates for sign coding

Rows are subsets of the columns, with membership indicating a negative answer.
The sets of admissible rows are closed under symmetric difference. A certificate
allows a repeated list of rows, with a separate set of active indices. Even on a
large sublist every short prescription must be frequent away from a small exception.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

variable {α ι : Type*} {q d j : ℕ}

/-- The finite alphabet in use, the list of rows and the active positions. -/
structure Code (α ι : Type*) where
  /-- The rows in the small alphabet. -/
  book : Finset (Finset ι)
  /-- The list of rows, possibly with repetitions. -/
  row : α → Finset ι
  /-- The active positions in the list. -/
  live : Finset α

namespace Code

variable (u : Code α ι)

/-- Prescribe negative signs on `A` and positive signs on the remainder of `S`. -/
def Fits (S A : Finset ι) (i : α) : Prop := ∀ a ∈ S, a ∈ u.row i ↔ a ∈ A

/-- At least the indicated proportion of a set satisfies a predicate. -/
def Many (C : Finset α) (k : ℕ) (p : α → Prop) : Prop :=
  ∃ L ⊆ C, C.card ≤ L.card * k ∧ ∀ i ∈ L, p i

/-- The frequency condition outside a given set of exceptional columns. -/
def Regular (q : ℕ) (C : Finset α) (D : Finset ι) : Prop :=
  ∀ S : Finset ι, S.card ≤ q → Disjoint S D → ∀ A ⊆ S, Many C (2 ^ (q + 1)) (u.Fits S A)

/-- The alphabet is a small group and the list allows large restrictions. -/
structure Good (q d j : ℕ) : Prop where
  /-- Size of the small alphabet. -/
  size : u.book.card ≤ volume q j
  /-- The zero word is allowed. -/
  zero : ∅ ∈ u.book
  /-- Closure under addition. -/
  add : ∀ A ∈ u.book, ∀ B ∈ u.book, ∃ C ∈ u.book, ∀ a, a ∈ C ↔ ¬ (a ∈ A ↔ a ∈ B)
  /-- Each row belongs to the group. -/
  mem : ∀ i, u.row i ∈ u.book
  /-- At least one row is active. -/
  nonempty : u.live.Nonempty
  /-- Every large sublist is regular off a small exceptional set. -/
  regular : ∀ C ⊆ u.live, u.live.card ≤ C.card * w d j →
    ∃ D, D.card ≤ q * w 4 j ∧ u.Regular q C D

variable {u} {C : Finset α}

/-- Keeping a sufficiently large fraction of the list costs one step in the root scale. -/
theorem Good.restrict (h : u.Good q d j) (hj : d + 1 ≤ j)
    (hs : C ⊆ u.live) (hc : u.live.card ≤ C.card * w (d + 1) j) :
    Good {u with live := C} q (d + 1) j := by
  refine ⟨h.size, h.zero, h.add, h.mem, ?_, fun L hL hcard ↦ ?_⟩
  · have hpos := (Finset.card_pos.mpr h.nonempty).trans_le hc
    exact Finset.card_pos.mp (Nat.pos_of_mul_pos_right hpos)
  · refine h.regular L (hL.trans hs) (hc.trans ?_)
    rw [← w_sq hj, ← Nat.mul_assoc]
    exact Nat.mul_le_mul_right _ hcard

end Code

end TopologyByExample.Forcing.CaptureSmall
