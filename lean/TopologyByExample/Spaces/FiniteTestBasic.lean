/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.Metacompactness

/-!
# Spaces determined by finite tests

Each test assigns a label to each tip. Isolated points are finite
partial labellings, repeated at every height. A neighbourhood at a tip
requires finitely many of its labels and a minimum height.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests

open Set

/-- A matrix of tests in which finitely many entries identify each tip. -/
structure Data where
  /-- Tips. -/
  Y : Type
  /-- Tests. -/
  I : Type
  /-- Labels. -/
  K : Type
  /-- The matrix entry at a test and a tip. -/
  label : I → Y → K
  /-- A finite test identifying the specified tip. -/
  distinguish : ∀ y : Y, ∃ J : Finset I,
    ∀ z : Y, y ≠ z → ∃ i ∈ J, label i y ≠ label i z

namespace Data

variable (D : Data)

/-- A single label assignment that separates the two sides of a given cut. -/
def Reads (A : Set D.Y) (i : D.I) : Prop :=
  ∀ y ∈ A, ∀ z ∉ A, D.label i y ≠ D.label i z

/-- Every cut of the tips can be read at one test. -/
def Universal : Prop := ∀ A : Set D.Y, ∃ i, D.Reads A i

/-- Two finite prescriptions disagree at a common test. -/
def Conflict (y z : D.Y) (J L : Finset D.I) : Prop :=
  ∃ i ∈ J, i ∈ L ∧ D.label i y ≠ D.label i z

/-- Simultaneous separation by assigning a finite test set at each tip. -/
def Separates : Prop :=
  ∃ h : D.Y → Finset D.I, ∀ y z, y ≠ z → D.Conflict y z (h y) (h z)

/-- A row of finitely many, possibly incomplete, test answers. -/
structure Row where
  /-- The recorded entries. -/
  graph : Finset (D.I × D.K)
  /-- A test has at most one recorded label. -/
  functional : ∀ i a b, (i, a) ∈ graph → (i, b) ∈ graph → a = b
  /-- Height above the first copy. -/
  height : ℕ

/-- A tip or an isolated row. -/
inductive Space
  | tip (y : D.Y)
  | row (r : D.Row)

open Space

/-- All rows extending the finite prescription, above the minimum height,
and one tip. -/
def patch (y : D.Y) (J : Finset D.I) (k : ℕ) : Set D.Space :=
  {x | match x with
  | tip z => z = y
  | row r => k ≤ r.height ∧ ∀ i ∈ J, (i, D.label i y) ∈ r.graph}

theorem mem_patch (y : D.Y) (J : Finset D.I) (k : ℕ) :
    tip y ∈ D.patch y J k := rfl

theorem patch_mono (y : D.Y) {J L : Finset D.I} {k l : ℕ} (h : J ⊆ L) (e : k ≤ l) :
    D.patch y L l ⊆ D.patch y J k := by
  rintro (z | r) h'
  · exact h'
  exact ⟨e.trans h'.1, fun i hi ↦ h'.2 i (h hi)⟩

end Data

end TopologyByExample.FiniteTests
