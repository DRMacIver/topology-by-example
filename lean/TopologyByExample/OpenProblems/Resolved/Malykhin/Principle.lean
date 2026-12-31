/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Basic

/-!
# An ideal dichotomy for countable groups

The ideal consists of nowhere dense sets. The two families model complements of
neighbourhoods of the identity and sets converging to it. The binary operation
sends a pair to the first point times the inverse of the second when the first
point differs from the identity. At the identity use a fixed nonidentity point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

/-- The two orthogonal families that would witness failure of the dichotomy. -/
structure Obstruction (I D C : Set (Set ℕ)) (f : ℕ → ℕ → ℕ) : Prop where
  proper : Set.univ ∉ I
  small : ∀ X : Set ℕ, X.Finite → X ∈ I
  lower : ∀ X ∈ I, ∀ Y : Set ℕ, Y ⊆ X → Y ∈ I
  union : ∀ X ∈ I, ∀ Y ∈ I, X ∪ Y ∈ I
  tests : ∀ X : Set ℕ, X ∉ I → ∀ F : ℕ → Set ℕ, (∀ j, F j ∈ I) →
    ∃ E : ℕ → Set ℕ,
      (∀ i, (E i).Infinite ∧ E i ⊆ X ∧ ∀ j, (E i ∩ F j).Finite) ∧
      ∀ Y ∈ I, ∃ i, (E i ∩ Y).Finite
  split : ∀ X : ℕ → Set ℕ, ∃ d ∈ D, ∀ i, X i ∉ I → X i ∩ d ∉ I
  cover : ∀ R : ℕ → ℕ → ℕ → Prop, (∀ i a b, R i a b ∨ R i a (f a b)) →
    ∃ c ∈ C, ∀ i m : ℕ, {a | ∃ b ∈ c, m < b ∧ R i a b} ∉ I
  orthogonal : ∀ c ∈ C, ∀ d ∈ D, (c ∩ d).Finite
  extract : ∀ A : Set ℕ, (∃ d ∈ D, ∀ a ∈ A, ∀ b, b ∈ d ∨ f a b ∈ d) ∨
    ∃ c ∈ C, (c ∩ A).Infinite

/-- The ideal dichotomy: no ideal and pair of families form an obstruction. -/
def Dichotomy : Prop :=
  ∀ (I D C : Set (Set ℕ)) (f : ℕ → ℕ → ℕ), ¬ Obstruction I D C f

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
