/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Abel

/-!
# Swapped commuting pairs and two-cocycles

If conjugation interchanges a commuting pair, evaluation of any two-cocycle
on the corresponding alternating chain is killed by two. A cocycle with
values in the field of two elements can show that the class is nonzero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- A commuting pair swapped by conjugation, together with a mod-two cocycle
that distinguishes the two orders. -/
structure SwappedPair (G : Type*) [Group G] where
  /-- First element. -/
  x : G
  /-- Second element. -/
  y : G
  /-- The conjugating element. -/
  t : G
  /-- The pair commutes. -/
  commute : x * y = y * x
  /-- Conjugation sends the first to the second. -/
  swapLeft : t * x = y * t
  /-- Conjugation sends the second to the first. -/
  swapRight : t * y = x * t
  /-- The detector. -/
  c : G → G → ZMod 2
  /-- Normalisation. -/
  unit : ∀ g, c g 1 = 0
  /-- The cocycle identity for trivial coefficients. -/
  cocycle : ∀ g h k, c g h + c (g * h) k = c g (h * k) + c h k
  /-- The cocycle distinguishes the two orders. -/
  detect : c x y ≠ c y x

namespace SwappedPair

variable {G A : Type*} [Group G] [AddCommGroup A]

private theorem swap_formula (P : G → G → A)
    (hp : ∀ g h k, P g h + P (g * h) k = P g (h * k) + P h k)
    (t x y : G) (hc : x * y = y * x) (hl : t * x = y * t) (hr : t * y = x * t) :
    P x y - P y x =
      P t x + P t y - P x t - P y t + P (x * y) t - P t (x * y) := by
  have a := hp t x y
  have b := hp y t y
  have d := hp y x t
  rw [hl] at a
  rw [hr] at b
  rw [← hc] at d
  rw [show P x y = P t x + P (y * t) y - P t (x * y) by rw [a]; abel,
    show P (y * t) y = P y (x * t) + P t y - P y t by rw [← b]; abel,
    show P y (x * t) = P y x + P (x * y) t - P x t by rw [d]; abel]
  abel

/-- Any two-cocycle with trivial action takes a two-torsion value on the
alternating chain of the swapped pair. -/
theorem two_nsmul_sub (D : SwappedPair G) (P : G → G → A)
    (hp : ∀ g h k, P g h + P (g * h) k = P g (h * k) + P h k) :
    2 • (P D.x D.y - P D.y D.x) = 0 := by
  have f := swap_formula P hp D.t _ _ D.commute D.swapLeft D.swapRight
  have g := swap_formula P hp D.t _ _ D.commute.symm D.swapRight D.swapLeft
  rw [← D.commute, add_comm (P D.t D.y), sub_right_comm] at g
  rw [two_nsmul, add_eq_zero_iff_eq_neg, neg_sub]
  exact f.trans g.symm

end SwappedPair

end TopologyByExample
