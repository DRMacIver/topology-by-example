/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# A fold in a real coordinate

Two separated reference values determine what counts as a long excursion.
The four turns of a fold need only be approximate at the outer ends.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.MeanChainable

/-- Real coordinates with two reference points whose values are far apart. -/
structure Levels (X : Type*) where
  /-- The coarse reading. -/
  q : X → ℝ
  /-- Lower reference point. -/
  a : X
  /-- Upper reference point. -/
  b : X
  /-- Gap between the two readings. -/
  gap : q a + 100 < q b

namespace Levels

variable {X : Type*} (Q : Levels X)

/-- Threshold for a low reading. -/
def lo := Q.q Q.a + 1

/-- Threshold for a high reading. -/
def hi := Q.q Q.b - 1

theorem gap' : Q.lo + 98 < Q.hi := by unfold lo hi; linarith [Q.gap]

/-- Reverse the sign of the readings to interchange high and low. -/
def rev : Levels X where
  q x := -Q.q x
  a := Q.b
  b := Q.a
  gap := by linarith [Q.gap]

@[simp] theorem rev_q (x : X) : Q.rev.q x = -Q.q x := rfl

@[simp] theorem rev_lo : Q.rev.lo = -Q.hi := by
  change -Q.q Q.b + 1 = -(Q.q Q.b - 1)
  linarith

@[simp] theorem rev_hi : Q.rev.hi = -Q.lo := by
  change -Q.q Q.a - 1 = -(Q.q Q.a + 1)
  linarith

/-- The finer reading controls the coarse reading at small scale. -/
def Controls (s : X → ℝ) : Prop :=
  ∃ δ : ℝ, 0 < δ ∧ ∀ x y, |s x - s y| < δ → |Q.q x - Q.q y| ≤ 1 / 3

theorem Controls.rev {Q : Levels X} {s : X → ℝ} (h : Q.Controls s) : Q.rev.Controls s := by
  obtain ⟨δ, hδ, hc⟩ := h
  refine ⟨δ, hδ, fun x y he ↦ ?_⟩
  rw [rev_q, rev_q, neg_sub_neg, abs_sub_comm]
  exact hc x y he

end Levels

/-- A down-up-down fold with its intermediate values bounded by adjacent
extrema in the order of the finer reading. -/
structure Fold {X : Type*} (Q : Levels X) (s : X → ℝ) where
  /-- First peak. -/
  a : X
  /-- First trough. -/
  b : X
  /-- Second peak. -/
  c : X
  /-- Second trough. -/
  d : X
  /-- Ordering of the first leg. -/
  ab : s a ≤ s b
  /-- Ordering of the middle leg. -/
  bc : s b ≤ s c
  /-- Ordering of the last leg. -/
  cd : s c ≤ s d
  /-- The middle leg starts low. -/
  low : Q.q b ≤ Q.lo
  /-- The middle leg ends high. -/
  high : Q.hi ≤ Q.q c
  /-- The first peak reaches at least the height of the second, up to one. -/
  peak : Q.q c ≤ Q.q a + 1
  /-- The last trough reaches at least the depth of the first, up to one. -/
  trough : Q.q d ≤ Q.q b + 1
  /-- Readings on the first leg. -/
  first : ∀ x, s a ≤ s x → s x ≤ s b → Q.q b ≤ Q.q x
  /-- Readings on the middle leg. -/
  middle : ∀ x, s b ≤ s x → s x ≤ s c → Q.q b ≤ Q.q x ∧ Q.q x ≤ Q.q c
  /-- Readings on the last leg. -/
  last : ∀ x, s c ≤ s x → s x ≤ s d → Q.q x ≤ Q.q c

end TopologyByExample.MeanChainable
