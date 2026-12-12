/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.MooreLSpace.Interface

/-!
# Rectangular patterns at the first uncountable ordinal

A row is assigned a finite degree. We require a prescribed pattern on a rectangle
only if the number of columns does not exceed the degree of any participating row.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0326

open MooreLSpace

/-- Moore's simultaneous oscillation conclusion for blocks of arbitrary finite size. -/
def BlockOsc (c : Ω → Ω → ℕ) : Prop :=
  ∀ (k l : ℕ) (A : Set (Fin k → Ω)) (B : Set (Fin l → Ω)),
    (∀ γ, ∃ a ∈ A, ∀ i, γ < a i) → (∀ γ, ∃ b ∈ B, ∀ j, γ < b j) →
    ∀ n : ℕ, ∃ a ∈ A, ∃ b : Fin (n + 1) → Fin l → Ω,
      (∀ m, b m ∈ B) ∧ (∀ i j m, a i < b m j) ∧
        ∀ i j m, c (a i) (b m j) = c (a i) (b 0 j) + (m : ℕ)

/-- Realization of color matrices on arbitrarily high blocks of distinct ordinals. -/
def RowPattern {D : Type} (d : Ω → ℕ) (c : Ω → Ω → D) : Prop :=
  (∀ n : ℕ, ∀ γ : Ω, ∃ α, γ < α ∧ n ≤ d α) ∧
    ∀ (k l : ℕ), 0 < k → 0 < l →
      ∀ (A : Set (Fin k → Ω)) (B : Set (Fin l → Ω)),
      (∀ γ, ∃ a ∈ A, ∀ i, γ < a i) → (∀ γ, ∃ b ∈ B, ∀ j, γ < b j) →
      (∀ a ∈ A, Function.Injective a) → (∀ b ∈ B, Function.Injective b) →
      (∀ a ∈ A, ∀ i, l ≤ d (a i)) →
      ∀ M : Fin k → Fin l → D, ∃ a ∈ A, ∃ b ∈ B, (∀ i j, a i < b j) ∧
        ∀ i j, c (a i) (b j) = M i j

end TopologyByExample.OpenProblems.Solutions.TbeOp0326
