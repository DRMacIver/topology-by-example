/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OldReals.Reading
public import TopologyByExample.Theorems.Transversal.Basic

/-!
# Clopen events on the grid

A family of clopens can be coded by its truth values at eventually
zero sequences. Each event is determined by some finite initial
segment, with no fixed bound required on the length.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter MeasureTheory
open scoped ENNReal

namespace TopologyByExample.Alpha.Transversal.Readings

open Forcing PartitionTight FairBits OldReals

/-- The finite word continued by zeros. -/
def fill (s : Str) (n : ℕ) := s.getD n false

/-- Coded families of clopen events. -/
structure Coded (D : Set (Set ℕ)) {ι : Type} [Primcodable ι] (E : ι → Set Stream) : Prop where
  /-- Membership at a finite word is arithmetic in D. -/
  ar : Ar D (fun p : ι × Str ↦ fill p.2 ∈ E p.1)
  /-- Some finite prefix determines membership. -/
  level : ∀ i, ∃ l, ∀ y z, seg y l = seg z l → (y ∈ E i ↔ z ∈ E i)

/-- A label and a point of the grid. -/
abbrev Label := ℕ × ℕ × ℕ

/-- Small in probability, first up the column and then across columns. -/
def Small (E : ℕ × ℕ → Set Stream) : Prop :=
  ∀ k : ℕ, ∀ᶠ n in atTop, ∀ᶠ m in atTop, bits (E (n, m)) ≤ 2⁻¹ ^ k

/-- An event which ignores the odd bits. -/
def EvenEvent (E : Set Stream) : Prop := ∀ y z, evens y = evens z → (y ∈ E ↔ z ∈ E)

end TopologyByExample.Alpha.Transversal.Readings
