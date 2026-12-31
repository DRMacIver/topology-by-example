/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaGame
public import TopologyByExample.Theorems.QuotientPointProperties
public import TopologyByExample.Theorems.QuotientCoverTests
public import TopologyByExample.Operators.IndiscreteBlowUps

/-!
# The k-Menger game on a Hausdorff reflection

It suffices that punctured subspaces of the Hausdorff quotient are Lindelöf.
This holds for the Kolmogorov quotient of a hereditarily Lindelöf R₁ space,
even if no individual point upstairs is a Gδ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CoverGames

open KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X]

/-- Separating a point from each other point, then taking a countable
subcover of its complement, gives countable closed pseudocharacter. -/
theorem closedPseudo_of_punctures [T2Space X]
    (h : ∀ x : X, IsLindelof ({x} : Set X)ᶜ) : CountableClosedPseudocharacter X := by
  intro x
  let Y := ({x} : Set X)ᶜ
  choose U V hu hv hxu hyv hd using fun y : Y ↦ t2_separation
    (show x ≠ y.val from fun e ↦ y.property e.symm)
  obtain ⟨S, hc, hs⟩ := (h x).elim_countable_subcover V hv
    (fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hyv _⟩)
  refine ⟨U '' S, hc.image _, forall_mem_image.mpr
    (fun y _ ↦ ⟨hu y, singleton_subset_iff.mpr (hxu y)⟩), Subset.antisymm ?_ ?_⟩
  · intro y hy
    by_contra hyn
    obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (hs hyn)
    have hcl := mem_iInter₂.mp hy _ (mem_image_of_mem U hi)
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hcl _ (hv i) hyi
    exact disjoint_left.mp (hd i) hz' hz
  refine subset_iInter₂ fun W hW ↦ ?_
  obtain ⟨i, _, rfl⟩ := hW
  exact singleton_subset_iff.mpr (subset_closure (hxu i))

variable [R1Space X] [HereditarilyLindelofSpace X]

/-- Every point in the Kolmogorov quotient is cut out by countably many
closed neighbourhoods. -/
theorem quotient_closedPseudo : CountableClosedPseudocharacter (SeparationQuotient X) := by
  have := t2Space_iff_r1Space.mpr (inferInstance : R1Space X)
  refine closedPseudo_of_punctures fun x ↦ ?_
  rw [← image_preimage_eq ({x} : Set (SeparationQuotient X))ᶜ SeparationQuotient.surjective_mk]
  exact (HereditarilyLindelofSpace.isLindelof _).image SeparationQuotient.continuous_mk

variable [Alpha.Space .four X]

/-- Game absorption gives α₁ in hereditarily Lindelöf R₁ spaces with α₄. -/
theorem alphaOne_of_hereditarilyLindelof (h : Wins .compact .fin .history X) :
    Alpha.Space .one X := by
  have := alphaFour_iff.mpr (inferInstance : Alpha.Space .four X)
  exact alphaOne_iff.mp (alphaOne (QuotientCoverTests.wins_iff.mpr h) quotient_closedPseudo)

/-- When the original space is sequential the same hypotheses give a
countable weak base. -/
theorem weak_of_hereditarilyLindelof [SequentialSpace X] (h : Wins .compact .fin .history X) :
    RadialMore.Weak X := by
  have := alphaFour_iff.mpr (inferInstance : Alpha.Space .four X)
  have := sequentialSpace_iff.mpr (inferInstance : SequentialSpace X)
  exact weaklyFirstCountable (weak_of_alphaFour (QuotientCoverTests.wins_iff.mpr h)
    quotient_closedPseudo)

end TopologyByExample.CoverGames
