/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne

/-!
# A selection principle for separated pairs of subsets of ω₁

Use the far relation of a proximity. The hypotheses amount to the rules
for pairs with disjoint closures and separation of each index from its tail.
A family of filter bases separated by these pairs is a way to specify
discrete points without requiring them to be among the original indices.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.FarPairs

/-- Symmetric separation with shrinking, finite unions and interpolation. -/
def System (R : Set OmegaOne → Set OmegaOne → Prop) : Prop :=
  (∀ A B, R A B →
    (∀ x : OmegaOne, x ∈ A → x ∉ B) ∧ R B A ∧
    (∀ C D, C ⊆ A → D ⊆ B → R C D) ∧
    (∃ C D, R A C ∧ R B D ∧ ∀ x : OmegaOne, x ∈ C ∨ x ∈ D)) ∧
  (∀ A B C, R A C → R B C → ∃ D, R D C ∧ A ⊆ D ∧ B ⊆ D) ∧
  ∀ i, ∃ A B, R A B ∧ i ∈ A ∧ ∀ j, i < j → j ∈ B

/-- Filter bases such that each is separated from all the others at once. -/
def Separated (R : Set OmegaOne → Set OmegaOne → Prop)
    (G : OmegaOne → Set OmegaOne → Prop) : Prop :=
  ∀ i, (∀ A, G i A → ∃ x, x ∈ A) ∧
    (∀ A B, G i A → G i B → ∃ C, G i C ∧ C ⊆ A ∧ C ⊆ B) ∧
    ∃ A B, R A B ∧ G i A ∧ ∀ j, j ≠ i → G j B

/-- Every such system on ω₁ admits ω₁ separated filter bases. -/
def Principle : Prop := ∀ R, System R → ∃ G, Separated R G

end TopologyByExample.FarPairs
