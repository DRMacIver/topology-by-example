/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle013
public import TopologyByExample.Spaces.TraceFanBasic
public import TopologyByExample.Theorems.AlphaProperties

/-!
# Matrix amalgamations with single choices from compact covers

The generators are the promised converging sets. The row bounds and
amalgamation requirements come from the matrix examples. An extra list
of sequences of omitted sets controls choices from compact covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Alpha.Rothberger

open TopologyByExample.Alpha.Matrix TraceFan

/-- A countable list of subsets of the grid. -/
abbrev Family := ℕ → Set Y

/-- The two strongest requirements need cofinite parts of the input sets. -/
def Whole (k : Kind) : Prop := k = .one ∨ k = .half

/-- The finite sets of indices already available at stage $a$. -/
def past (a : I) : Set (Finset I) := {s | ∀ i ∈ s, i < a}

/-- The part of the ideal already generated at stage $a$. -/
def Earlier (A : I → Set Y) (a : I) (B : Set Y) : Prop :=
  ∃ s ∈ past a, (B \ pieces A s).Finite

/-- Every earlier finite union can be avoided, even after adding finitely many points. -/
def Ready (A : I → Set Y) (a : I) (E : Family) : Prop :=
  ∀ s ∈ past a, TraceFan.Avoids E (pieces A s)

/-- Conditions imposed on the family of generators. A sequence of omitted sets
can be used from its listing stage onwards. With whole input sets we also
require that it already avoids every earlier finite union. -/
structure System (p : Plan) (G : I → Family) (A : I → Set Y) : Prop where
  /-- The rows belong to the generated ideal. -/
  rows : ∀ n, Small A (row n)
  /-- The generated ideal lies within the matrix bound. -/
  bound : ∀ B, Small A B → p.small B
  /-- Every eligible array in the ideal has an amalgamation in the ideal. -/
  amalgamate : ∀ s, Eligible p.yes s → (∀ n, Small A (s n)) →
    ∃ H ⊆ ⋃ n, s n, H.Infinite ∧ Small A H ∧ Captures s H p.yes
  /-- Every positive set has an infinite orthogonal subset. -/
  witness : ∀ B, ¬ Small A B → ∃ D ⊆ B, D.Infinite ∧ Orth A D
  /-- From a bounded stage onwards the indicated choices can be protected. -/
  preserve : ∃ b : I, ∀ i ≥ b, ∀ j ≤ i, (∀ n, Orth A (G j n)) →
    (Whole p.yes → Ready A i (G j)) → ∀ s ∈ past i,
    TraceFan.Avoids (G j) (pieces A s) → TraceFan.Avoids (G j) (pieces A s ∪ A i)

/-- The finite unions of earlier generators form a countable family. -/
theorem countable_past (a : I) : (past a).Countable := by
  classical
  refine (countable_range (fun t : Finset (Iio a) ↦ t.image Subtype.val)).mono ?_
  intro s hs
  refine ⟨s.attach.image (fun i ↦ ⟨i.val, hs i.val i.property⟩), ?_⟩
  dsimp only
  rw [Finset.image_image]
  exact Finset.attach_image_val

end TopologyByExample.Alpha.Rothberger
