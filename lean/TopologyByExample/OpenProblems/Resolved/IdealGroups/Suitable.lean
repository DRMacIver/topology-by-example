/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.AnalyticGroups.Dichotomy

/-!
# Countable invariant ideals in a topological group

We use right translates in the covering argument, and take closure
inside the group whenever a small set occurs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.IdealGroups

variable {G : Type} [Group G] [TopologicalSpace G]

/-- Properties used in the application of the index-test dichotomy. -/
structure Suitable (J : Set G → Prop) : Prop where
  proper : ¬ J univ
  small : ∀ A : Set G, A.Finite → J A
  lower : ∀ A, J A → ∀ B, B ⊆ A → J B
  union : ∀ A, J A → ∀ B, J B → J (A ∪ B)
  closed : ∀ A, J A → J (closure A)
  right : ∀ A, J A → ∀ b : G, J ((· * b) '' A)
  tests : ∀ X, ¬ J X → ∀ N : ℕ → Set G, (∀ j, J (N j)) → X ⊆ ⋃ j, N j →
    ∃ Z : ℕ → Set ℕ, (∀ i, (Z i).Infinite) ∧
      ∀ Y, J Y → ∃ i, (Z i \ {j | ∃ k ∈ X \ Y, k ∈ N j}).Finite

/-- A countable family refining every identity neighborhood modulo the ideal. -/
def AlmostNetwork (J : Set G → Prop) : Prop :=
  ∃ A : ℕ → Set G, (∀ i, ¬ J (A i)) ∧
    ∀ U ∈ 𝓝 (1 : G), ∃ i, J (A i \ U)

end TopologyByExample.OpenProblems.Resolved.IdealGroups
