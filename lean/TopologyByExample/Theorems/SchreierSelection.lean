/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HittingPrinciples

/-!
# Selection principles for finite subsets of the natural numbers

Use the Schreier family, including the empty set. Its nonempty members
are finite sets whose cardinalities are bounded by their least elements.
A test is a family of blocks with arbitrarily large minima. One version
uses sets of codes meeting the tests, the other uses sets of integers
containing entire blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Schreier

open Set Cardinal

/-- A member of the Schreier family. -/
def Block := {a : Set ℕ // ∀ i ∈ a, #a ≤ i}

/-- A block above a prescribed bound. -/
def Above (a : Block) (m : ℕ) : Prop := ∀ i ∈ a.val, m < i

/-- A test has blocks above every bound. -/
def Late (W : Set Block) : Prop := ∀ m, ∃ a ∈ W, Above a m

/-- Closure under unions that remain in the Schreier family. -/
def Closed (c : Block → ℕ) (B : Set ℕ) : Prop :=
  ∀ a b e : Block, e.val = a.val ∪ b.val → c a ∈ B → c b ∈ B → c e ∈ B

/-- A family meeting countably many tests on the codes at once. -/
def Catches (c : Block → ℕ) (F : Set (Set ℕ)) : Prop :=
  ∀ W : ℕ → Set ℕ, (∀ n m, ∃ a, c a ∈ W n ∧ Above a m) →
    ∃ B ∈ F, ∀ n, ∃ i ∈ W n, i ∈ B

/-- A family containing a block from each test, for each countable list
of tests. -/
def Captures (F : Set (Set ℕ)) : Prop :=
  ∀ W : ℕ → Set Block, (∀ n, Late (W n)) → ∃ B ∈ F, ∀ n, ∃ a ∈ W n, a.val ⊆ B

/-- A bound beyond which no sequence can escape the family. -/
def Traps (F : Set (Set ℕ)) (d : ℕ → ℕ) : Prop :=
  ∀ g : ℕ → ℕ, (∀ i, d i < g i) → ∃ B ∈ F, ∃ N, ∀ n ≥ N, g n ∈ B

/-- With a fixed coding, catching the tests by sets closed under
admissible unions reflects to small subfamilies. -/
def Small : Prop :=
  ∃ c : Block → ℕ, Function.Injective c ∧ ∀ F : Set (Set ℕ),
    (∀ B ∈ F, Closed c B) → Catches c F → ∃ E ⊆ F, #E ≤ ℵ₁ ∧ Catches c E

/-- Small families capturing all tests trap all sufficiently rapid
selections. -/
def Bound : Prop :=
  ∀ F : Set (Set ℕ), #F ≤ ℵ₁ → Captures F → ∃ d, Traps F d

/-- The joint finite block principles. -/
def Principles : Prop :=
  Small ∧ Bound ∧ ¬ CardinalCharacteristics.boundingNumber = aleph 1

/-- Test a family using blocks in place of their codes. -/
theorem catches_iff {c : Block → ℕ} {F : Set (Set ℕ)} :
    Catches c F ↔ ∀ W : ℕ → Set Block, (∀ n, Late (W n)) →
      ∃ B ∈ F, ∀ n, ∃ a ∈ W n, c a ∈ B := by
  constructor
  · intro h W hw
    obtain ⟨B, hb, he⟩ := h (fun n ↦ c '' W n) (fun n m ↦ by
      obtain ⟨a, ha, hm⟩ := hw n m
      exact ⟨a, mem_image_of_mem c ha, hm⟩)
    refine ⟨B, hb, fun n ↦ ?_⟩
    obtain ⟨_, ⟨a, ha, rfl⟩, h⟩ := he n
    exact ⟨a, ha, h⟩
  intro h W hw
  obtain ⟨B, hb, he⟩ := h (fun n ↦ c ⁻¹' W n) hw
  exact ⟨B, hb, fun n ↦ let ⟨a, ha, h⟩ := he n; ⟨c a, ha, h⟩⟩

end TopologyByExample.Schreier
