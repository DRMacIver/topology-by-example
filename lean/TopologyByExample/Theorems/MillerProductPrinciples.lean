/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph

/-!
# Three combinatorial assumptions for Menger products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SelectionPrinciples

open Cardinal Set

/-- There is a reaping family of size at most ℵ₁. -/
def MillerReaping : Prop :=
  ∃ B : Set (Set ℕ), #B ≤ ℵ₁ ∧ (∀ b ∈ B, b.Infinite) ∧
    ∀ x : Set ℕ, ∃ b ∈ B, b ⊆ x ∨ Disjoint b x

/-- For at most ℵ₁ families, each containing sets that include arbitrarily late
intervals of any prescribed lengths, one infinite set is almost contained in
some member of each family. -/
def MillerGrouping : Prop :=
  ∀ D : Set (Set (Set ℕ)), #D ≤ ℵ₁ →
    (∀ d ∈ D, ∀ f : ℕ → ℕ, ∃ a ∈ d, ∀ k, ∃ n ≥ k, Icc n (f n) ⊆ a) →
    ∃ b : Set ℕ, b.Infinite ∧ ∀ d ∈ D, ∃ a ∈ d, ∃ k : ℕ, ∀ n ∈ b, k ≤ n → n ∈ a

/-- For each sequence of binary approximations, prescribe at most ℵ₁ sequences
of prefix lengths. A single threshold function allows every real to be
approximated by a sequence meeting each of its prescriptions below threshold. -/
def MillerApproximation : Prop :=
  ∀ F : (ℕ → Set ℕ) → Set (ℕ → ℕ), (∀ a, #(F a) ≤ ℵ₁) →
    ∃ d : ℕ → ℕ, ∀ x : Set ℕ, ∃ a : ℕ → Set ℕ, ∀ b ∈ F a, ∃ n,
      b n < d n ∧ ∀ i < b n, (i ∈ x ↔ i ∈ a n)

/-- The three simultaneous hypotheses for the Menger product theorem. -/
def MillerPrinciples : Prop :=
  MillerReaping ∧ MillerGrouping ∧ MillerApproximation

end TopologyByExample.SelectionPrinciples
