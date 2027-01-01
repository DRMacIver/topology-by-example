/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Classification
public import TopologyByExample.Theorems.Transversal.Hitting.Obstruction
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.TypeStar

/-!
# The same ideal in different positions

The bounded block ideal can always occupy both of the later positions.
Under the Cohen trace hypothesis it cannot occupy the first position
on any array.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.Alpha.RowGraphs

open TopologyByExample.Alpha.Matrix Triple

/-- The first ideal is minimal and the other two are the block ideal. -/
theorem occupancy_later :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Ground x ∧
      Displays x {s : Set ℕ | s.Finite} occupancy occupancy :=
  display_fin occupancy_weakLaw occupancy_weakLaw (Set.Subset.rfl)

/-- Under the Cohen hypothesis this particular infinite-intersection ideal
is closed below the bounding number but is never the cofinite ideal. -/
theorem occupancy_positions (h : SetTheory.CohenRowTraces.Hypothesis) :
    (∃ (X : Type) (_ : TopologicalSpace X) (x : X), Ground x ∧
      Displays x {s : Set ℕ | s.Finite} occupancy occupancy) ∧
    ClosedBelowBounding occupancy ∧
      ∀ (Z : Type*) [TopologicalSpace Z] (z : Z) (s : ℕ → Set Z), Rows z s →
        rowIdeal .cofinite z s ≠ occupancy :=
  ⟨occupancy_later, occupancy_no_rows h⟩

assert_standard_axioms occupancy_positions

end TopologyByExample.Alpha.RowGraphs
