/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OldReals.Basic
public import TopologyByExample.Forcing.StringMeasure.Points
public import TopologyByExample.Forcing.PartitionTight.Labels

/-!
# Reading a real with unused random bits

For each real one can use just the even digits of a random sequence
in a continuous reading by old finite sets of words. The odd digits
are still available for selection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.OldReals

open Set Filter PartitionTight RandomGuess
open scoped ENNReal

/-- A point of Cantor space. -/
abbrev Stream := ℕ → Bool

/-- Read only the even bits. -/
def evens (z : Stream) (n : ℕ) := z (2 * n)

/-- Each set of words in D of finite weight meets the sequence only
finitely often. -/
def Passes (D : Set (Set ℕ)) (z : Stream) : Prop :=
  ∀ S : Set Str, (Ar D fun s ↦ s ∈ S) → weight S ≠ ∞ →
    ∀ᶠ n in atTop, seg z n ∉ S

/-- Read each real in E from a random sequence in E using a code in D.
Only the even bits enter the reading. -/
def Reads (D E : Set (Set ℕ)) : Prop :=
  ∀ X ∈ E, ∃ z : Stream, {n | z n = true} ∈ E ∧ Passes D z ∧
    ∃ H : ℕ → Set Str, (Ar D fun p : ℕ × Str ↦ p.2 ∈ H p.1) ∧
      (∀ i, ∃ l, ∀ s ∈ H i, s.length = l) ∧
      ∀ i, i ∈ X ↔ ∃ l, seg (evens z) l ∈ H i

/-- A single family suffices to supply old functions and readings. -/
def Readable : Prop :=
  ∃ D : Set (Set ℕ), ArithClosed D ∧
    (∀ g : ℕ → ℕ, ∃ f : ℕ → ℕ, Ar D (fun p : ℕ × ℕ ↦ f p.1 = p.2) ∧
      ∀ᶠ n in atTop, g n ≤ f n) ∧ Reads D univ

end TopologyByExample.Forcing.OldReals
