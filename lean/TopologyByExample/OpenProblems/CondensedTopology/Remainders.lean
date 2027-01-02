/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.StoneCechRemainder

/-!
# Almost disjoint regular opens in the Stone–Čech remainder of the naturals

The two questions ask for almost disjoint families of prescribed sizes in the remainder of
the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample.OpenProblems.CondensedTopology

/-- Almost disjointness on a space in the sense of Lambie-Hanson and Schrittesser,
*Generalized almost disjoint families and injective Banach spaces*, Definition 2.1
(arXiv:2606.02040). -/
def IsAlmostDisjointRegularOpenFamily {X : Type*} [TopologicalSpace X]
    (𝒜 : Set (Set X)) : Prop :=
  (∀ U ∈ 𝒜, IsRegularOpen U ∧ ¬ IsCompact U) ∧
    𝒜.Pairwise fun U V ↦ IsCompact (U ∩ V)

/-- The remainder of the naturals admits an almost disjoint family of exactly size `κ`. -/
def HasRemainderFamilyOfSize (κ : Cardinal.{0}) : Prop :=
  ∃ 𝒜 : Set (Set StoneCechRemainder), IsAlmostDisjointRegularOpenFamily 𝒜 ∧ #𝒜 = κ

/-- Lambie-Hanson and Schrittesser, Question 4.3 (arXiv:2606.02040).
Does ZFC prove that ℕ* admits an almost disjoint family of size `2 ^ ℵ₁`?
Theorem C gives such a family when the bounding number equals the continuum. -/
def RemainderFamilyTwoPowAlephOne : Prop :=
  HasRemainderFamilyOfSize (2 ^ ℵ₁)

/-- Lambie-Hanson and Schrittesser, Question 4.3 (arXiv:2606.02040).
Does ZFC prove that ℕ* admits an almost disjoint family of size `2 ^ continuum`?
Under CH the two sizes in Question 4.3 coincide. -/
def RemainderFamilyTwoPowContinuum : Prop :=
  HasRemainderFamilyOfSize (2 ^ continuum)

end TopologyByExample.OpenProblems.CondensedTopology
