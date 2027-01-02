/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Spaces.LeafBundle013

/-!
# Almost disjoint families with thinning obstructions

We ask that any sequence of infinite subsets of distinct members
can be thinned to avoid full transversals covered by finitely many
members. This is compatible with maximality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Sparse

open TopologyByExample.Alpha.Matrix

/-- A maximal almost disjoint family containing the standard rows and
supporting a failure of full selection across any distinct generators. -/
structure ThinFamily (F : Set (Set D)) : Prop where
  /-- The initial generators include all the rows. -/
  rows : ∀ n, row n ∈ F
  /-- Distinct generators are almost disjoint. -/
  ad : ∀ A ∈ F, ∀ B ∈ F, A ≠ B → (A ∩ B).Finite
  /-- Maximality ensures that every infinite set has an infinite
  subset covered by just one generator. -/
  tall : ∀ A : Set D, A.Infinite → ∃ B ∈ F, (A ∩ B).Infinite
  /-- Thin any array on distinct generators to defeat every finite union. -/
  escape : ∀ b : ℕ → Set D, Injective b → (∀ n, b n ∈ F) →
    ∀ s : ℕ → Set D, (∀ n, s n ⊆ b n ∧ (s n).Infinite) →
    ∃ t : ℕ → Set D, (∀ n, t n ⊆ s n ∧ (t n).Infinite) ∧
      ∀ C : Set (Set D), C.Finite → C ⊆ F → ∃ n, Disjoint (t n) (⋃₀ C)

end TopologyByExample.Alpha.Transversal.Sparse
