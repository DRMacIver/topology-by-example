/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Restrictions
public import TopologyByExample.Theorems.AlphaTriple.Raw
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Avoiding functions with a sequence of sets

Zero codes a missing value of a partial function. A positive value
codes exactly one forbidden point in that row. The same family of
partial functions is used for each of the three requirements.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation

namespace RowGraphs

open TopologyByExample.Alpha.Matrix Triple

/-- The choices avoid every forbidden partial function on all but finitely
many indices. The finite set may depend on the function. -/
def Evades (F : Set (ℕ → ℕ)) (S : ℕ → Set ℕ) : Prop :=
  ∀ f ∈ F, {n | ∃ k ∈ S n, f n = k + 1}.Finite

/-- The sets of indices permitting choices of the required sizes. -/
def permits (q : Portion) (F : Set (ℕ → ℕ)) : Set (Set ℕ) :=
  {E | ∃ S, Evades F S ∧ ∀ n ∈ E, q.Takes univ (S n)}

/-- One family imposes all three requirements. -/
structure Presents (F : Set (ℕ → ℕ)) (B H T : Set (Set ℕ)) : Prop where
  /-- Cofinite choices. -/
  cofinite : permits .cofinite F = B
  /-- Infinite choices. -/
  infinite : permits .infinite F = H
  /-- Single choices. -/
  hit : permits .hit F = T

end RowGraphs

end TopologyByExample.Alpha
