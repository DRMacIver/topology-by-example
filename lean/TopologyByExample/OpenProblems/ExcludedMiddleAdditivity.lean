/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# A lower bound for the additivity of the excluded middle property

Shelah and Tsaban define the cardinal in Problem 23 of arXiv:math/0304019
by families whose union is dominating. Each member of the family has its own
function avoiding middles. This distinguishes the question from the partition
condition in TBE-OP-3755.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.ExcludedMiddleAdditivity

open Set Cardinal TopologyByExample.CardinalCharacteristics

/-- Must a family of sets with the excluded middle property whose union dominates
Baire space have at least as many members as the covering number for meagre sets? -/
@[expose] public def covMeagre_le_add : Prop :=
  ∀ 𝒴 : Set (Set (ℕ → ℕ)),
    (∀ Y ∈ 𝒴, ∃ g : ℕ → ℕ, (∀ f ∈ Y, ¬ EventuallyLeNat g f) ∧
      ∀ f ∈ Y, ∀ h ∈ Y, {n | f n < g n ∧ g n ≤ h n}.Finite ∨
        {n | h n < g n ∧ g n ≤ f n}.Finite) →
    (∀ g : ℕ → ℕ, ∃ f ∈ ⋃₀ 𝒴, EventuallyLeNat g f) →
    covMeagre ≤ #𝒴

end TopologyByExample.OpenProblems.ExcludedMiddleAdditivity
