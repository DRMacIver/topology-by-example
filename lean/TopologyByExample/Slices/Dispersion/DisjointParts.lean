/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Disjoint
public import TopologyByExample.Slices.Dispersion.Circle
public import TopologyByExample.Slices.Dispersion.Double
public import TopologyByExample.Slices.Dispersion.StarBlock
import all TopologyByExample.Slices.Dispersion.Factors
import all TopologyByExample.Slices.Dispersion.TailCover
import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.TinyBundle007
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Countable dispersion parts with controlled arc signs

Use the comb to turn off local arc connectedness, the doubled endpoint to
turn off arc connectedness, and the circle to introduce nonzero first homology.
An extra real line makes the sign of the fixed point property irrelevant
on the doubled endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.Pilot

open PolishSpaces CWComplexes LocalHomotopy

variable {X : Type} [TopologicalSpace X] {a b z p g D l m s c t h w A F : Prop}

/-- Record both arc signs of a simply connected acyclic part. -/
theorem Factor.arcMix (u : Factor X a b z p D m s c w F)
    (hl : LocallyArcConnectedSpace X ↔ l) (hA : ArcConnectedSpace X ↔ A) :
    ArcMix a b z p True D l m s c True True w A F :=
  ⟨X, inferInstance, u.part, hl, hA⟩

/-- A connected summand with both arc signs positive. -/
theorem Summand.arcMix [T1Space X] [LocallyArcConnectedSpace X] [ArcConnectedSpace X]
    (u : Summand X g D t h) (hf : FixedPointProperty X ↔ F) :
    ArcMix True True True True g D True True True True t h True True F := by
  obtain ⟨⟨x⟩, ha, hb, hz, hp, hg, hd, hm, hs, hc, ht, hh, hw⟩ := u
  exact ⟨X, inferInstance, ⟨inferInstance, ⟨x, isClosed_singleton⟩,
    iff_true_intro (alphaOne_iff.mpr ha), iff_true_intro hb, iff_true_intro hz,
    iff_true_intro hp, hg, hd, iff_true_intro hm, iff_true_intro hs, iff_true_intro hc,
    ht, hh, iff_true_intro hw, hf⟩, iff_true_intro inferInstance, iff_true_intro inferInstance⟩

/-- The one-point space is neutral under conjunction. -/
theorem pointArcMix :
    ArcMix True True True True True True True True True True True True True True True :=
  pointBlock.factor.arcMix (iff_true_intro inferInstance) (iff_true_intro inferInstance)

/-- The weak countable star loses α₁ and retains both arc signs. -/
theorem weakArcMix :
    ArcMix False True True True True True True True True True True True True True True := by
  have := CWStar.contractibleSpace (ι := ℕ)
  have := CWStar.cwComplexSpace (ι := ℕ)
  have := cw_locallyPathConnected (X := CountableStar)
  have := locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected (X := CountableStar)
  have := injectivelyPathConnectedSpace_of_t2_pathPreconnected (X := CountableStar)
  exact PilotStar.block.factor.arcMix (iff_true_intro inferInstance) (iff_true_intro inferInstance)

/-- The real line switches off the fixed point sign. -/
theorem lineArcMix :
    ArcMix True True True True True True True True True True True True True True False := by
  have := realLine_embeddableInRealLine
  have := locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected (X := ℝ)
  have := injectivelyPathConnectedSpace_of_t2_pathPreconnected (X := ℝ)
  have u : Factor ℝ True True True True True True True True True False :=
    ⟨iff_true_intro alphaOne_of_firstCountable, iff_true_intro inferInstance,
      iff_true_intro embeddableInRealLine_countableDimensional,
      iff_true_intro CountablePiWeight.of_second,
      iff_true_intro embeddableInRealLine_hasCountableDispersionSet,
      iff_true_intro (semi_of_weak weak_of_contractible), iff_true_intro strong_of_paracompact,
      iff_true_intro real_subpara,
      iff_true_intro CompactHausdorff.secondCountable_weightAtMostContinuum,
      contractible_simplyConnected, contractible_acyclic, iff_false_intro
        realLine_not_fixedPointProperty, 0, isClosed_singleton⟩
  exact u.arcMix (iff_true_intro inferInstance) (iff_true_intro inferInstance)

/-- Rotation supplies the fixed-point-free map on the circle. -/
theorem circleArcMix :
    ArcMix True True True True True True True True True True True False True True False := by
  have := injectivelyPathConnectedSpace_of_t2_pathPreconnected (X := Circle)
  apply circleSummand.arcMix
  refine iff_false_intro fun hf ↦ ?_
  obtain ⟨x, hx⟩ := hf.out (fun x ↦ -x) continuous_neg
  exact x.neg_ne_self hx

/-- The comb changes the local arc sign only. -/
theorem combArcMix :
    ArcMix True True True True True True False True True True True True True True True := by
  have := combSpace_contractible
  have := realLine_embeddableInRealLine
  have : CountableDimensionalSpace ℝ := embeddableInRealLine_countableDimensional
  have : CountableDimensionalSpace (ℝ × ℝ) := prod_countableDimensional
  have := injectivelyPathConnectedSpace_of_t2_pathPreconnected (X := CombSpace)
  obtain ⟨x⟩ := (inferInstance : Nonempty CombSpace)
  have u : Block CombSpace True True True True True :=
    ⟨iff_true_intro alphaOne_of_firstCountable, iff_true_intro inferInstance,
      countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal,
      iff_true_intro CountablePiWeight.of_second, combSpace_hasCountableDispersionSet,
      iff_true_intro strong_of_paracompact, iff_true_intro subparacompact_compact,
      CompactHausdorff.secondCountable_weightAtMostContinuum,
      combSpace_contractible, combSpace_fixedPointProperty, x, isClosed_singleton⟩
  exact u.factor.arcMix (iff_false_intro fun _ ↦ CombSpace.not_locallyConnectedSpace inferInstance)
    (iff_true_intro inferInstance)

open PilotDouble Replacement in
private theorem double_dispersion : HasCountableDispersionSet Space := by
  have := unitInterval_embeddableInRealLine
  obtain ⟨D, hc, hd⟩ := (embeddableInRealLine_hasCountableDispersionSet (X := I)).exists_set
  let T := select defaultPoint '' D ∪ range (mk (F := Labels) 0)
  refine ⟨T, (hc.image _).union (countable_range _), ?_⟩
  intro S hs hconn
  have ex (x : Space) (hx : x ∈ S) : select defaultPoint x.base = x := by
    rcases section_cover 0 outside defaultPoint x with ⟨b, rfl⟩ | h
    · rfl
    · exact (hs hx (Or.inr h)).elim
  have hsub : base '' S ⊆ Dᶜ := by
    rintro _ ⟨x, hx, rfl⟩ he
    exact hs hx (Or.inl ⟨x.base, he, ex x hx⟩)
  have he := hd _ hsub (hconn.image _ continuous_base.continuousOn)
  intro x hx y hy
  exact (ex x hx).symm.trans ((congrArg (select defaultPoint)
    (he (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))).trans (ex y hy))

open PilotDouble in
/-- A locally arc-connected space with two points not joined by any embedded arc. -/
theorem doubleArcMix :
    ArcMix True True True True True True True True True True True True True False False := by
  have := compact
  have := contractible
  have v : Factor Space True True True True True True True True True
      (FixedPointProperty Space) :=
    ⟨iff_true_intro alpha, iff_true_intro (Replacement.baire_iff.mpr inferInstance),
      iff_true_intro dimension, iff_true_intro (Replacement.pi_iff.mpr CountablePiWeight.of_second),
      iff_true_intro double_dispersion, iff_true_intro (semi_of_weak weak_of_contractible),
      iff_true_intro strong_of_paracompact, iff_true_intro subparacompact, iff_true_intro weight,
      contractible_simplyConnected, contractible_acyclic, Iff.rfl, root, isClosed_singleton⟩
  simpa only [and_true, and_false] using
    (v.arcMix (iff_true_intro localArcs) (iff_false_intro not_arcConnected)).join lineArcMix

assert_standard_axioms doubleArcMix

end TopologyByExample.Pilot
