/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWu

/-!
# Offset matrices for the Peng–Wu construction

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

/-- The constant column differences of Peng and Wu's Theorem 7. We phrase
uncountable disjoint families as cofinal families of increasing tuples,
from which disjoint subfamilies can be extracted by recursion. -/
def OffsetHypothesis (c : Ω → Ω → ℕ) : Prop :=
  ∀ k l : ℕ, ∀ (A : Set (Fin k → Ω)) (B : Set (Fin (l + 1) → Ω)),
    (∀ γ, ∃ a ∈ A, ∀ i, γ < a i) → (∀ γ, ∃ b ∈ B, ∀ j, γ < b j) →
    (∀ a ∈ A, StrictMono a) → (∀ b ∈ B, StrictMono b) →
    ∃ A' ⊆ A, ∃ B' ⊆ B, (∀ γ, ∃ a ∈ A', ∀ i, γ < a i) ∧
      (∀ γ, ∃ b ∈ B', ∀ j, γ < b j) ∧ ∃ d : Fin k → Fin (l + 1) → ℤ,
      ∀ a ∈ A', ∀ b ∈ B', (∀ i, a i < b 0) → ∀ i j,
        (c (a i) (b j) : ℤ) = c (a i) (b 0) + d i j

end TopologyByExample.PengWu
