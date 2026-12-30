/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecMartin.Extent
public import TopologyByExample.Theorems.NodecDensity.Classes
public import TopologyByExample.Theorems.NodecObstruction.Small

/-!
# Counting indistinguishability classes in nodec spaces of countable spread

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecMartin

open Cardinal SetTheory KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X] [CountableSpread X]
  (hm : MartinsAxiomKappa ℵ₁) (hn : NodecSpace X)

include hm hn in
theorem spread [T2Space X] : Countable X :=
  countable hm hn countableExtent_of_countableSpread ccc_of_countableSpread

include hm hn in
theorem r1 [R1Space X] : Countable (SeparationQuotient X) := by
  have : CountableSpread (SeparationQuotient X) :=
    countableSpread_of_embedding isEmbedding_mkSection
  exact spread hm (hn.of_isEmbedding isEmbedding_mkSection)

include hm hn in
/-- It also suffices to separate distinct closed points, even without
the R₀ property. -/
theorem classes (hs : NodecDensity.Separates X) : Countable (SeparationQuotient X) := by
  let Z := {z : SeparationQuotient X | mkSection z ∉ NodecDensity.closedPoints X}
  have h : Countable Z := by
    choose U ho hu _ hi using fun z : Z ↦ NodecDensity.local_class hn hs z.property
    refine CountableSpread.countable_index (fun z : Z ↦ mkSection z.val) U ho ?_
    intro i j
    refine ⟨fun hj ↦ Subtype.ext ?_, by rintro rfl; exact hu _⟩
    simpa only [mk_mkSection] using SeparationQuotient.mk_eq_mk.mpr (hi i _ hj)
  have := NodecDensity.hausdorff hs
  have : CountableSpread (NodecDensity.closedPoints X) :=
    countableSpread_of_embedding .subtypeVal
  have h' : Countable (NodecDensity.closedPoints X) :=
    spread hm (hn.of_isEmbedding .subtypeVal)
  have hd := (countable_coe_iff.mp h').image SeparationQuotient.mk
  refine countable_univ_iff.mp ((hd.union (countable_coe_iff.mp h)).mono fun z _ ↦ ?_)
  by_cases hz : mkSection z ∈ NodecDensity.closedPoints X
  · exact .inl ⟨mkSection z, hz, mk_mkSection z⟩
  · exact .inr hz

include hm hn in
theorem quotient (hs : R1Space X ∨ PseudonormalSpace X ∨ CollectionwiseHausdorffSpace X) :
    Countable (SeparationQuotient X) := by
  rcases hs with h | h | h
  · exact r1 hm hn
  · exact classes hm hn NodecDensity.pseudo
  exact classes hm hn NodecDensity.cwh

include hm hn in
theorem profile (hs : R1Space X ∨ PseudonormalSpace X ∨ CollectionwiseHausdorffSpace X) :
    CountableNetwork X ∧ SigmaCompactSpace X ∧ CoverGames.Wins .point .one .current X ∧
      SelectionPrinciples.OmegaGamma X := by
  have := quotient hm hn hs
  exact NodecObstruction.selection

include hm hn in
theorem t0 [T0Space X] (hs : NodecDensity.Separates X) : Countable X := by
  have := classes hm hn hs
  have hi : Injective (SeparationQuotient.mk (X := X)) := fun _ _ h ↦
    (SeparationQuotient.mk_eq_mk.mp h).eq
  exact hi.countable

end TopologyByExample.NodecMartin
