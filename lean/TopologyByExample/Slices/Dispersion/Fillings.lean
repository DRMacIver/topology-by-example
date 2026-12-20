/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Insert
public import TopologyByExample.Slices.Dispersion.ConeProfile
public import TopologyByExample.Slices.Dispersion.CompactStarProfile
import all TopologyByExample.Slices.Dispersion.TailCover
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.TinyBundle007

/-!
# Compact fibres for removing cuts

An ordinary interval makes no additional change. The Hilbert cube, comb,
cone and a compact star of large weight each switch off one further sign.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.Pilot

open PolishSpaces

private theorem metric_filling {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    [SecondCountableTopology Y] [ContractibleSpace Y] [Nontrivial Y] {z l : Prop}
    (hf : FixedPointProperty Y) (hz : CountableDimensionalSpace Y ↔ z)
    (hl : LocallyArcConnectedSpace Y ↔ l) :
    Filling True z l True True True True := by
  have := injectivelyPathConnectedSpace_of_t2_pathPreconnected (X := Y)
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  exact ⟨Y, inferInstance, inferInstance, inferInstance, ⟨y, IsGδ.singleton _⟩, inferInstance,
    fun _ ↦ hf, iff_true_intro alphaOne_of_firstCountable, hz, hl, iff_true_intro inferInstance,
    iff_true_intro subparacompact_compact, iff_true_intro ⟨_, isBasis_countableBasis _,
      (le_aleph0_iff_set_countable.mpr (countable_countableBasis _)).trans aleph0_le_continuum⟩,
    iff_true_intro inferInstance⟩

/-- The neutral replacement. -/
theorem intervalFilling : Filling True True True True True True True := by
  have := unitInterval_embeddableInRealLine
  have := unitInterval_contractible
  have := locallyInjectivelyPathConnectedSpace_unitInterval
  exact metric_filling unitInterval_fixedPointProperty
    (iff_true_intro embeddableInRealLine_countableDimensional) (iff_true_intro inferInstance)

/-- The Hilbert cube defeats countable dimension. -/
theorem hilbertFilling : Filling True False True True True True True := by
  have := hilbertCube_contractible
  have := unitInterval_contractible
  have := locallyInjectivelyPathConnectedSpace_unitInterval
  have := Pi.locallyPathConnectedSpace (Z := fun _ : ℕ ↦ I)
  have := locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected (X := ℕ → I)
  refine metric_filling fixedPointProperty_hilbertCube (iff_false_intro ?_)
    (iff_true_intro inferInstance)
  exact fun _ ↦ not_weaklyInfiniteDimensionalSpace_hilbertCube
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- The comb is arc connected but fails local arc connectedness. -/
theorem combFilling : Filling True True False True True True True := by
  have := combSpace_contractible
  have : Nontrivial CombSpace := not_subsingleton_iff_nontrivial.mp
    fun _ ↦ CombSpace.not_locallyConnectedSpace inferInstance
  have := realLine_embeddableInRealLine
  have : CountableDimensionalSpace ℝ := embeddableInRealLine_countableDimensional
  have : CountableDimensionalSpace (ℝ × ℝ) := prod_countableDimensional
  exact metric_filling combSpace_fixedPointProperty
    (iff_true_intro (countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal))
    (iff_false_intro fun _ ↦ CombSpace.not_locallyConnectedSpace inferInstance)

open PilotCone UniformCone in
/-- The cone defeats subparacompactness without losing compactness. -/
theorem coneFilling : Filling True True True True False True True := by
  have he : ({apex} : Set PilotCone.Space) = altitude ⁻¹' {0} := by
    change _ = {z | altitude z = 0}
    rw [← range_level]
    ext z
    simp [level, eq_comm]
  have hg : IsGδ ({apex} : Set PilotCone.Space) := he ▸
    (IsGδ.singleton (0 : I)).preimage continuous_altitude
  have hn := (embedding_radial (PilotCorner.up .double 0)).injective.nontrivial
  exact ⟨PilotCone.Space, inferInstance, hn, inferInstance, ⟨_, hg⟩, contractibleSpace,
    fun _ ↦ fixedPointProperty, iff_true_intro alphaOne, iff_true_intro countableDimensionalSpace,
    iff_true_intro locallyArcConnectedSpace, iff_true_intro inferInstance,
    iff_false_intro not_subparacompact, iff_true_intro weightAtMostContinuum,
    iff_true_intro arcConnectedSpace⟩

open PilotCompactStar in
/-- A compact star of more than continuum many arms defeats the weight bound. -/
theorem largeFilling : Filling True True True True True False True := by
  let i : Set ℝ := ∅
  have he : ({arm i 1} : Set (Space (Set ℝ))) = proj i ⁻¹' {1} := by
    ext x
    constructor
    · rintro rfl
      exact proj_arm _ _
    intro h
    have hp : proj i x = 1 := h
    exact (arm_proj (hp ▸ one_ne_zero : proj i x ≠ 0)).symm.trans (congrArg (arm i) hp)
  have hg : IsGδ ({arm i 1} : Set (Space (Set ℝ))) :=
    he ▸ (IsGδ.singleton (1 : I)).preimage (proj i).continuous
  exact ⟨Space (Set ℝ), inferInstance, inferInstance, inferInstance, ⟨_, hg⟩, inferInstance,
    fun _ ↦ fixedPointProperty, iff_true_intro (alphaOne_iff.mpr alphaOne),
    iff_true_intro countableDimensionalSpace, iff_true_intro locallyArcConnectedSpace,
    iff_true_intro inferInstance, iff_true_intro subparacompact, iff_false_intro not_weight,
    iff_true_intro arcConnectedSpace⟩

end TopologyByExample.Pilot
