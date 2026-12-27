/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferFunctionCrossings
public import TopologyByExample.Theorems.PrueferFunctionCriterion
public import TopologyByExample.Theorems.PrueferFunctionDiagonal

/-!
# Point-countable π-bases without diagonal concentration

When the set of centres has size continuum, the two directions give
the finite injectivity tests. The Gδ diagonal precludes a criterion
in terms of large subsets concentrated on coincidence diagonals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open Cardinal

variable {A : Set ℝ}

theorem point_countable (h : #A = 𝔠) : PointCountablePiBase (Space A) :=
  criterion.mpr (tests_of_continuum h)

theorem no_large_family (A : Set ℝ) :
    ¬ ∃ (k : ℕ → ℕ) (B : ∀ m, Set (Fin (k m + 2) → Domain A)), (⨆ m, #(B m)) = #(Domain A) ∧
      ∀ m, Disjoint (B m) (coincidence (Domain A) (k m + 2)) ∧
        Concentrated (B m) (coincidence (Domain A) (k m + 2)) :=
  no_concentration (domain_diagonal A)

theorem full_size : #(Set.univ : Set ℝ) = 𝔠 := mk_univ.trans mk_real

end TopologyByExample.PrueferFunction
