/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Characters

/-!
# Simultaneous tests in a binary matrix

Countable vertical patterns can be realized outside any prescribed countable
set of columns. Countably many robust lists of clopen tests can be assigned
to any finite tuple of rows outside one countable exception set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.FinalRows

/-- A binary matrix realizing countable projections and simultaneous robust tests. -/
structure Matrix (I : Type) where
  /-- Rows indexed by the first uncountable ordinal, with Cantor entries. -/
  row : OmegaOne → I → ℕ → Bool
  /-- Every nonempty open set contains a row. -/
  dense : DenseRange row
  /-- Every countable pattern occurs on a fresh column. -/
  columns : ∀ J : Set OmegaOne, J.Countable → ∀ w : OmegaOne → ℕ → Bool,
    ∀ B : Set I, B.Countable → ∃ i ∉ B, ∀ α ∈ J, row α i = w α
  /-- Outside one countable exception set, finite sets of rows simultaneously
  visit the assigned tests infinitely often. -/
  simultaneous : ∀ U : ℕ → ℕ → Set (I → ℕ → Bool), (∀ z n, IsClopen (U z n)) →
    (∀ z, Robust (U z)) → ∃ J : Set OmegaOne, J.Countable ∧
      ∀ F : Finset OmegaOne, (∀ α ∈ F, α ∉ J) → ∀ g : OmegaOne → ℕ,
        ∃ᶠ n in atTop, ∀ i ∈ F, row i ∈ U (g i) n

end TopologyByExample.OpenProblems.Resolved.FinalRows
