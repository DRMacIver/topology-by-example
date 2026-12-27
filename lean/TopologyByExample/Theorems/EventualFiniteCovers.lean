/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Topology.Basic

/-!
# Strategies that eventually cover each finite set

The family presented in a round may contain the whole space. Each finite set
must be contained in one selected member in all sufficiently late rounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample

/-- A strategy with access to the history, selecting finitely many sets in each round
(at most one if `single` is true) and eventually catching each finite set. -/
def EventualCovers (X : Type*) [TopologicalSpace X] (single : Bool) : Prop :=
  ∃ σ : (ℕ → Set (Set X)) → ℕ → Set (Set X),
    (∀ U V n, (∀ i ≤ n, U i = V i) → σ U n = σ V n) ∧
    ∀ U : ℕ → Set (Set X),
      (∀ n, (∀ v ∈ U n, IsOpen v) ∧ ∀ F : Set X, F.Finite → ∃ v ∈ U n, F ⊆ v) →
        (∀ n, σ U n ⊆ U n ∧ (σ U n).Finite ∧ (single = true → (σ U n).Subsingleton)) ∧
          ∀ F : Set X, F.Finite → ∀ᶠ n in atTop, ∃ v ∈ σ U n, F ⊆ v

end TopologyByExample
