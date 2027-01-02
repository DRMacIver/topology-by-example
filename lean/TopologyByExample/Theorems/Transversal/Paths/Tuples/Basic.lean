/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Paths.Basic

/-!
# The convergence test on tuples of grid points

A set converging to the tuple of distinguished points must pass
the height tests in each coordinate. Each specific grid point can
also occur only finitely many times in a fixed coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Alpha.Transversal.Paths

open CardinalCharacteristics

/-- The coordinate images are bounded and the coordinate projections
have finite fibres on the set of tuples. -/
def BoundedTuples {I : Type} (f : BoundingIndex → ℕ → ℕ) (A : Set (I → D)) : Prop :=
  ∀ j, Bounded f ((fun x ↦ x j) '' A) ∧ ∀ d, {x ∈ A | x j = d}.Finite

end TopologyByExample.Alpha.Transversal.Paths
