/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Countable

/-!
# A countable test for arrays of subsets of the integers

An array of infinite sets provides a gap condition on sets of indices.
Given an arbitrary second array, countably many unions over such index
sets test whether a set meets at least one row infinitely.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.PropertyDCohen

open Set

variable {I : Type}

/-- Some fixed lower endpoint admits arbitrarily long gaps amongst
these rows. -/
def Gaps (R : I → Set ℕ) (B : Set I) : Prop :=
  ∃ k : ℕ, ∀ n : ℕ, ∃ i ∈ B, ∀ m : ℕ, m < n → k ≤ m → m ∉ R i

/-- An infinite intersection with every test union guarantees an infinite
intersection with an individual row. -/
def Tests (X : I → Set ℕ) (L : Set (Set I)) : Prop :=
  ∀ Z : Set ℕ, (∀ B ∈ L, ((⋃ i ∈ B, X i) ∩ Z).Infinite) → ∃ i, (X i ∩ Z).Infinite

/-- The countable test principle for arrays. -/
def Principle : Prop :=
  ∃ (I : Type) (R : I → Set ℕ), (∀ i, (R i).Infinite) ∧
    ∀ X : I → Set ℕ, ∃ L : Set (Set I), L.Countable ∧ (∀ B ∈ L, Gaps R B) ∧ Tests X L

end TopologyByExample.Forcing.PropertyDCohen
