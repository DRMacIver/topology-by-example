/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin009

/-!
# Small ω-hitting subfamilies and the bounding number

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Alpha

/-- One member meets all the infinite test sets in infinitely many points. -/
def OmegaHitting {X : Type} (H : Set (Set X)) : Prop :=
  ∀ A : ℕ → Set X, (∀ i, (A i).Infinite) → ∃ B ∈ H, ∀ i, (A i ∩ B).Infinite

/-- Every ω-hitting family of infinite subsets of ℕ has an ω-hitting
subfamily of size at most ℵ₁. -/
def SmallHitting : Prop :=
  ∀ H : Set (Set ℕ), (∀ B ∈ H, B.Infinite) → OmegaHitting H →
    ∃ G ⊆ H, #G ≤ aleph 1 ∧ OmegaHitting G

/-- The two hypotheses from the Laver iteration used in Dow's theorem. -/
def LaverPrinciples : Prop :=
  SmallHitting ∧ ¬ CardinalCharacteristics.boundingNumber = aleph 1

/-- The size bound on the chosen family is strictly below the bounding number. -/
theorem LaverPrinciples.not_boundingNumber_eq_aleph_one (h : LaverPrinciples) :
    ¬ CardinalCharacteristics.boundingNumber = Cardinal.aleph 1 :=
  h.2

end TopologyByExample.Alpha
