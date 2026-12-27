/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Countable codes for a family of partial matchings

Only countably many states are needed at each coordinate.
Given a finite specification of pairs, choose one realisation
respecting the current level of agreement whenever possible.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.MartinPower

/-- A coordinate of the construction, with its levels of agreement. -/
structure Slot (D E : Type) where
  /-- The available realisations at this coordinate. -/
  State : Type
  /-- Initial realisation. -/
  start : State
  /-- Which pairs a realisation matches. -/
  hits : State → D × E → Prop
  /-- Agreement to the given precision. -/
  agree : ℕ → State → State → Prop
  refl : ∀ n x, agree n x x
  symm : ∀ {n x y}, agree n x y → agree n y x
  trans : ∀ {n x y z}, agree n x y → agree n y z → agree n x z
  mono : ∀ {n m x y}, n ≤ m → agree m x y → agree n x y
  zero : ∀ x y, agree 0 x y

/-- Finite instructions for a single coordinate. -/
abbrev Code (D E : Type) := List (ℕ × Finset (D × E))

variable {D E : Type}

namespace Slot

variable (Q : Slot D E)

/-- A state satisfying a finite set of matching requirements. -/
def Fits (x : Q.State) (K : Finset (D × E)) : Prop :=
  ∀ p ∈ K, Q.hits x p

/-- Satisfiability subject to agreement with a given state at level n. -/
def Extends (n : ℕ) (x : Q.State) (K : Finset (D × E)) : Prop :=
  ∃ y, Q.agree n x y ∧ Q.Fits y K

open Classical in
/-- Select one realisation when carrying out a feasible instruction. -/
noncomputable def decode : Code D E → Q.State
  | [] => Q.start
  | (n, K) :: c =>
    if h : Q.Extends n (decode c) K then h.choose else decode c

theorem step {n : ℕ} {K : Finset (D × E)} {c : Code D E}
    (h : Q.Extends n (Q.decode c) K) :
    Q.agree n (Q.decode c) (Q.decode ((n, K) :: c)) ∧ Q.Fits (Q.decode ((n, K) :: c)) K := by
  rw [decode, dite_eq_left h]
  exact h.choose_spec

/-- A sequence satisfying every prescribed pair to arbitrary precision. -/
def Realizes (R : Set (D × E)) (v : ℕ → Q.State) : Prop :=
  (∀ n m, n ≤ m → Q.agree n (v n) (v m)) ∧
  ∀ p ∈ R, ∀ n, ∃ x, Q.agree n (v n) x ∧ Q.hits x p

end Slot

end TopologyByExample.MartinPower
