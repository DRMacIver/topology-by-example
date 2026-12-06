/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen 6.S.prime_ideals_maximal: prime ideals and ultrafilters of Boolean algebras are maximal

The item makes two remarks. The first, that prime ideals and ultrafilters in a Boolean algebra are always
maximal, is formalized here: the two statements are the glossary's `IsPrimeBooleanIdeal` and
`IsBooleanUltrafilter` on an arbitrary Boolean algebra, each concluding the glossary's maximality notion
(`IsMaximalBooleanIdeal`, resp. `IsMaximalBooleanFilter`, maximal for inclusion among Boolean ideals,
resp. filters). The item's remaining sentences are not formalized: the claim that ZF cannot prove that the
Fréchet filter on `ω` extends to an ultrafilter, and the claim that some models of ZF have only principal
ultrafilters on `ω`. Both are deferred meta-mathematical claims about provability and models (class
`DEFERRED_META`). The item needs no hypothesis beyond the book's, and no degenerate-case hypothesis is added.
Both maximality statements are proved directly from the definitions: a prime ideal contains one of each
complementary pair, and an ultrafilter contains one of each pair, so a larger proper ideal or filter cannot
contain an element outside the smaller one.

This file was written by Claude Haiku 5.5 (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 6.S.prime_ideals_maximal. In a Boolean algebra, every prime ideal is a maximal ideal. -/
theorem isMaximalBooleanIdeal_of_isPrimeBooleanIdeal {B : Type u} [BooleanAlgebra B] {I : Set B}
    (hI : IsPrimeBooleanIdeal I) : IsMaximalBooleanIdeal I := by
  obtain ⟨hI, hp⟩ := hI
  refine ⟨hI, fun J hJ hIJ => ?_⟩
  refine Set.Subset.antisymm ?_ hIJ
  intro u hu
  by_contra hnu
  have hc : uᶜ ∈ I := (hp u).resolve_left hnu
  have htop : u ⊔ uᶜ ∈ J := hJ.2.2.2.1 u hu uᶜ (hIJ hc)
  rw [sup_compl_eq_top] at htop
  exact hJ.2.2.1 htop

/-- Halbeisen 6.S.prime_ideals_maximal. In a Boolean algebra, every ultrafilter is a maximal filter. -/
theorem isMaximalBooleanFilter_of_isBooleanUltrafilter {B : Type u} [BooleanAlgebra B] {F : Set B}
    (hF : IsBooleanUltrafilter F) : IsMaximalBooleanFilter F := by
  obtain ⟨hF, hp⟩ := hF
  refine ⟨hF, fun G hG hFG => ?_⟩
  refine Set.Subset.antisymm ?_ hFG
  intro v hv
  by_contra hnv
  have hc : vᶜ ∈ F := (hp v).resolve_left hnv
  have hbot : v ⊓ vᶜ ∈ G := hG.2.2.2.1 v hv vᶜ (hFG hc)
  rw [inf_compl_eq_bot] at hbot
  exact hG.2.1 hbot

end Halbeisen
