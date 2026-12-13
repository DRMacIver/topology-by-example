/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals

/-!
# The matrix coloring used on the family of squares

The parameter is recorded separately from the tuple. Both the parameters and
the entries of the selected tuples will be in the required order.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo

/-- On arbitrarily high tuples, every prescribed finite matrix occurs between
two tuples with both their indices and their coordinates in increasing blocks. -/
def MatrixColor (c : Omega2 → Omega2 → ℕ) : Prop :=
  ∀ (k : ℕ) (S : Set Omega2) (a : Omega2 → Fin k → Omega2),
    (∀ ξ, ∃ α ∈ S, ξ < α ∧ ∀ i, ξ < a α i) →
    (∀ α ∈ S, Function.Injective (a α)) → ∀ H : Fin k → Fin k → ℕ,
    ∃ α ∈ S, ∃ β ∈ S, α < β ∧ (∀ i j, a α i < a β j) ∧
      ∀ i j, c (a α i) (a β j) = H i j

end TopologyByExample.OpenProblems.Solutions.TbeOp0442
