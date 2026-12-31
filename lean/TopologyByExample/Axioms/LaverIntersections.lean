/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SchreierSelection

/-!
# Selecting for all finite intersections

An array of sets tests the members of a family of sets.
For each row either a member is contained in that row or a finite initial
segment should suffice to see the failure of containment, allowing finitely
many exceptions per member. The conclusion is that a single sequence of
finite initial segments detects all finite intersections eventually
within prescribed sets meeting them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section


namespace TopologyByExample.LaverMasks

open Set Filter

/-- Every finite intersection meets each prescribed set. -/
def Meets (H : Set (Set ℕ)) (D : ℕ → Set ℕ) : Prop :=
  ∀ E ⊆ H, E.Finite → ∀ n : ℕ, ∃ j ∈ D n, ∀ x ∈ E, j ∈ x

/-- In each row a zero records a member contained in the row. Positive
bounds give finite witnesses to noncontainment with finitely many
exceptions per member. -/
def Detects (H : Set (Set ℕ)) (A : ℕ → Set ℕ) (f : ℕ → ℕ) : Prop :=
  (∀ i, f i = 0 → ∃ x ∈ H, x ⊆ A i) ∧
    ∀ x ∈ H, ∀ᶠ i in atTop, f i = 0 ∨ ∃ j < f i, j ∈ x ∧ j ∉ A i

/-- Every array has a sequence of bounds for the family. -/
def Bounded (H : Set (Set ℕ)) : Prop :=
  ∀ A : ℕ → Set ℕ, ∃ f, Detects H A f

/-- For each finite intersection, each sufficiently late initial segment
contains a witness to meeting the prescribed set. -/
def Hits (H : Set (Set ℕ)) (D : ℕ → Set ℕ) (d : ℕ → ℕ) : Prop :=
  ∀ E ⊆ H, E.Finite → ∀ᶠ n in atTop, ∃ j ∈ D n, j < d n ∧ ∀ x ∈ E, j ∈ x

/-- The selection principle for finite intersections. -/
def Intersections : Prop :=
  ∀ (H : Set (Set ℕ)) (D : ℕ → Set ℕ), Meets H D → Bounded H → ∃ d, Hits H D d

/-- The selection principles for Schreier sets together with selection for finite
intersections. -/
def Principles : Prop :=
  Schreier.Principles ∧ Intersections

end TopologyByExample.LaverMasks
