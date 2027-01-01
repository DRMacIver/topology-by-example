/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Sliced.Escape
public import TopologyByExample.Theorems.SparseTwin002
public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Splitting codes for a maximal almost disjoint family

At the first set that splits a given generator, record the position
and all the sides followed modulo finite sets at earlier positions.
This use of the first splitting coordinate is inspired by O. Guzmán,
P-points, MAD families and cardinal invariants, Section 5.2.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter

namespace TopologyByExample.Alpha.Transversal.Coded

variable {ι : Type}

/-- A bit chooses one side of a partition. -/
def side (T : Set ℕ) (b : Bool) : Set ℕ := if b then T else Tᶜ

/-- Both sides of T meet A in infinitely many points. -/
def Cuts (T A : Set ℕ) : Prop := ∀ b, (A ∩ side T b).Infinite

/-- Simultaneous splitting of countably many sets. -/
def SplitsAll (S : ι → Set ℕ) : Prop :=
  ∀ s : ℕ → Set ℕ, (∀ n, (s n).Infinite) → ∃ i, ∀ n, Cuts (S i) (s n)

variable [LinearOrder ι]

/-- Initial decisions and the first splitting position. Bits at i and
later are immaterial. -/
def Mark (S : ι → Set ℕ) (A : Set ℕ) (i : ι) (d : ι → Bool) : Prop :=
  Cuts (S i) A ∧ ∀ j < i, (A \ side (S j) (d j)).Finite

/-- No two distinct generators admit a common code. -/
def Different (S : ι → Set ℕ) (M : Set (Set ℕ)) : Prop :=
  ∀ A ∈ M, ∀ B ∈ M, ∀ i d, Mark S A i d → Mark S B i d → A = B

end TopologyByExample.Alpha.Transversal.Coded
