/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Covering.Basic
public import TopologyByExample.Spaces.StoneCechRemainder

/-!
# Almost disjoint regular opens and double covers of Stone–Čech remainders

The two cardinal bounds concern the remainder of the natural numbers. The covering question
uses an open part of the remainder of a discrete product with countably many rows.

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

/-- Each horizontal row of `A` is finite. -/
def IsRowFinite {ι : Type*} (A : Set (ℕ × ι)) : Prop :=
  ∀ n : ℕ, {i : ι | (n, i) ∈ A}.Finite

/-- The union of the clopen traces of row-finite sets in the Stone–Čech remainder
of the discrete space `ℕ × ι`. Membership of `A` in an ultrafilter represents membership
of the corresponding point in the closure of `A`. -/
abbrev RowFiniteRemainder (ι : Type*) :=
  {u : Ultrafilter (ℕ × ι) // u ∉ range (pure : ℕ × ι → Ultrafilter (ℕ × ι)) ∧
    ∃ A : Set (ℕ × ι), IsRowFinite A ∧ A ∈ u}

/-- Every cover locally trivial with fibre `Fin 2` admits a global trivialisation over `X`. -/
def AllDoubleCoversTrivial (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (E : Type) [TopologicalSpace E] (p : E → X), (∀ x, IsEvenlyCovered p x (Fin 2)) →
    ∃ h : E ≃ₜ X × Fin 2, ∀ e, (h e).1 = p e

/-- Assuming CH, must every double cover of the row-finite remainder be trivial
for every infinite width? A negative answer requires a model of CH with a nontrivial cover.

This TBE question is motivated by Basak et al., *Higher derived limits, Kurepa families
and Chang's Conjecture* (arXiv:2611.18011), Question 5.1, with `n = 0`, `m = 2` and
`H = ℤ/2`. The authors ask about vanishing of a derived limit. They do not pose the
covering question, and no equivalence is asserted here. -/
def RowFiniteRemainderDoubleCoversOfCH : Prop :=
  continuum.{0} = ℵ₁ → ∀ (ι : Type) [Infinite ι], AllDoubleCoversTrivial (RowFiniteRemainder ι)

end TopologyByExample.OpenProblems.CondensedTopology
