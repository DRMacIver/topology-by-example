/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# Local π-bases and biorthogonal systems

To distinguish many functions, assign each a pair of test points.
The assigned function must separate them and every other function
must take equal values at those two points. We require both the
functions and their test points to lie in a prescribed open region.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.CpTag

variable {X : Type} [TopologicalSpace X]

/-- A π-base of U made up of ambient open sets. -/
def Base (U : Set X) (P : Set (Set X)) : Prop :=
  (∀ V ∈ P, IsOpen V ∧ V.Nonempty ∧ V ⊆ U) ∧
    ∀ W, IsOpen W → W.Nonempty → W ⊆ U → ∃ V ∈ P, V ⊆ W

/-- A bidiscrete system supported in U, indexed by I. -/
def Tags (U : Set X) (I : Type) : Prop :=
  ∃ t : I → C(X, ℝ), (∀ i, ∀ x ∉ U, t i x = 0) ∧
    ∀ i, ∃ x ∈ U, ∃ y ∈ U, t i x ≠ t i y ∧ ∀ j, j ≠ i → t j x = t j y

end TopologyByExample.OpenProblems.Resolved.CpTag
