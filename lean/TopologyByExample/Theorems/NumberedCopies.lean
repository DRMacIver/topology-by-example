/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Maps.Basic
public import Mathlib.Basic.Countable.Basic
public import Mathlib.Data.Fin.Basic

/-!
# Numbering points by the sizes of their indistinguishability classes

Replace each point of a countable space by a nontrivial finite set with
all the copies topologically indistinguishable. Use distinct sizes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NumberedCopies

variable (X : Type) [Countable X]

/-- A fixed injection of the original set into the natural numbers. -/
def d : X → ℕ := (Countable.exists_injective_nat X).choose

theorem injective : Function.Injective (d X) := (Countable.exists_injective_nat X).choose_spec

/-- The point with number n has n + 2 copies. -/
def Space := Σ x : X, Fin (d X x + 2)

variable {X}

/-- Forget the copy number. -/
def project (x : Space X) : X := x.1

/-- Choose the first copy. -/
def sectionMap (x : X) : Space X := ⟨x, 0⟩

variable [TopologicalSpace X]

instance : TopologicalSpace (Space X) := .induced project inferInstance

theorem inducing : Topology.IsInducing (project (X := X)) := ⟨rfl⟩

omit [TopologicalSpace X] in
@[simp] theorem project_section (x : X) : project (sectionMap x) = x := rfl

omit [TopologicalSpace X] in
theorem surjective : Function.Surjective (project (X := X)) := fun x ↦ ⟨sectionMap x, rfl⟩

theorem section_continuous : Continuous (sectionMap (X := X)) :=
  inducing.continuous_iff.mpr continuous_id

end TopologyByExample.NumberedCopies
