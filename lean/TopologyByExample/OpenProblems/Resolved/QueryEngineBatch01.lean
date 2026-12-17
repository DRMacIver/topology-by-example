/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order
public import TopologyByExample.ForbiddenTriples.LocalPaths
public import TopologyByExample.ForbiddenTriples.Separation
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Operators.ConsolidatedPart03
public import TopologyByExample.Operators.ConsolidatedPart04
public import TopologyByExample.Prelude
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle09
public import TopologyByExample.Spaces.DomainTheory.Bundle01
public import TopologyByExample.Spaces.DomainTheory.Bundle06
public import TopologyByExample.Spaces.GroupsAndActions.Bundle01
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle07
public import TopologyByExample.Theorems.Connectedness.Bundle02
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle12
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle03
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle07
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBase.Bundle01
public import TopologyByExample.Theorems.PiBase.Bundle02
public import TopologyByExample.Theorems.PiBase.Bundle04
public import TopologyByExample.Theorems.PiBase.Bundle05
public import TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.Separation.Bundle05
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle08
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Submetrizable

/-!
# Query-engine resolutions (batch 01): 12 curated frontier open problems

This module resolves 12 frontier-mined open problems in ZFC found by refreshing the
topological space query engine against the open-problem catalogue:

* **Linearly orderable submetrizable spaces** (`TBE-OP-9422`, `TBE-OP-9908`, `TBE-OP-9924`,
  `TBE-OP-9979`): every linearly orderable submetrizable space has a `G_δ`-diagonal and is
  therefore metrizable, hence perfectly normal, hereditarily paracompact, paracompact, and
  metacompact.
* **Linearly orderable realcompact / metacompact spaces** (`TBE-OP-10106`, `TBE-OP-10486`,
  `TBE-OP-10604`): every linearly orderable realcompact space is Dieudonné complete and
  monotonically normal, hence paracompact and metacompact; every linearly orderable metacompact
  space is collectionwise normal and metacompact, hence paracompact.
* **Linear orderability of small or scattered metrizable spaces** (`TBE-OP-10832`, `TBE-OP-10951`,
  `TBE-OP-10956`): every scattered completely metrizable space and every metrizable space of
  cardinality `< 𝔠` is ultraparacompact metrizable, hence linearly orderable.
* **Constructed witnesses** (`TBE-OP-11154`, `TBE-OP-11219`):
  - `TBE-OP-11154`: the closed-point wedge of the Boolean incidence space and the Sierpiński space
    is Noetherian, rigid, and not locally path-connected.
  - `TBE-OP-11219`: the uniform-height cone over the cofinite topology on `Set (Set ℝ)` is
    embedded-arc-connected, hereditarily Lindelöf, and has weight exceeding `𝔠`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Resolved.QueryEngineBatch01

private theorem metrizable_of_orderable_submetrizable {X : Type} [TopologicalSpace X]
    (hord : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
    (hsub : SubmetrizableSpace X) :
    TopologicalSpace.MetrizableSpace X := by
  have := hsub
  have hg : IsGδ (Set.diagonal X) := gdeltaDiagonal_of_submetrizable
  exact LocallyOrderableSpace.metricDiagonal hord hg

private theorem paracompact_of_orderable_realcompact {X : Type} [TopologicalSpace X]
    (hord : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
    (hreal : RealcompactSpace X) :
    ParacompactSpace X := by
  have := hreal
  have : GeneralizedOrderedSpace X := generalizedOrdered_of_orderable hord
  have : MonotonicallyNormalSpace X := SatV2.monotonicallyNormal_of_generalizedOrdered
  have : DieudonneCompleteSpace X := dieudonneComplete_of_realcompact
  exact MonotoneCover.paracompact

private theorem orderable_of_card_lt_continuum_metrizable {X : Type} [TopologicalSpace X]
    (hcard : Cardinal.mk X < Cardinal.continuum)
    (hmet : TopologicalSpace.MetrizableSpace X) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  have := hmet
  have : StronglyZeroDimensionalSpace X := strong_zero_of_small hcard
  have : ParacompactSpace X := paracompactSpace_of_pseudoMetrizableSpace
  have : NormalSpace X := normalSpace_of_paracompactSpace_of_regularSpace
  have : UltranormalSpace X := ultra_of_normal_strong
  have : UltraparacompactSpace X := ultraparacompact_of_ultranormal
  exact OrderedPartition.orderable

/-- Resolution of `TBE-OP-9422`: every linearly orderable submetrizable space is paracompact. -/
theorem not_curated100Frontier9422 : ¬ Curated100Frontier9422 := by
  rintro ⟨X, _, hord, hsub, hnp⟩
  have := metrizable_of_orderable_submetrizable hord hsub
  exact hnp paracompactSpace_of_pseudoMetrizableSpace

/-- Resolution of `TBE-OP-9908`: every linearly orderable submetrizable space is
perfectly normal. -/
theorem not_curated100Frontier9908 : ¬ Curated100Frontier9908 := by
  rintro ⟨X, _, hord, hsub, hnp⟩
  have := metrizable_of_orderable_submetrizable hord hsub
  exact hnp inferInstance

/-- Resolution of `TBE-OP-9924`: every linearly orderable submetrizable space is
hereditarily paracompact. -/
theorem not_curated100Frontier9924 : ¬ Curated100Frontier9924 := by
  rintro ⟨X, _, hord, hsub, hnp⟩
  have := metrizable_of_orderable_submetrizable hord hsub
  exact hnp CompactHausdorff.metrizable_hereditarilyParacompact

/-- Resolution of `TBE-OP-9979`: every linearly orderable submetrizable space is metacompact. -/
theorem not_curated100Frontier9979 : ¬ Curated100Frontier9979 := by
  rintro ⟨X, _, hord, hsub, hnm⟩
  have := metrizable_of_orderable_submetrizable hord hsub
  have : ParacompactSpace X := paracompactSpace_of_pseudoMetrizableSpace
  exact hnm inferInstance

/-- Resolution of `TBE-OP-10106`: every linearly orderable realcompact space is paracompact. -/
theorem not_curated100Frontier10106 : ¬ Curated100Frontier10106 := by
  rintro ⟨X, _, hord, hreal, hnp⟩
  exact hnp (paracompact_of_orderable_realcompact hord hreal)

/-- Resolution of `TBE-OP-10486`: every linearly orderable metacompact space is paracompact. -/
theorem not_curated100Frontier10486 : ¬ Curated100Frontier10486 := by
  rintro ⟨X, _, hord, hmeta, hnp⟩
  have := hmeta
  have : GeneralizedOrderedSpace X := generalizedOrdered_of_orderable hord
  have : T2Space X := t2Space_of_exists_linearOrder hord
  have : CompletelyNormalSpace X := by
    obtain ⟨o, ho⟩ := hord
    exact @OrderTopology.completelyNormalSpace X o _ ho
  have : PseudonormalSpace X := PseudonormalSpace.of_normal
  have : RegularSpace X := PseudonormalSpace.regular
  have : StronglyCollectionwiseNormalSpace X := LocallyOrderableSpace.strongCollectionwise
  have : CollectionwiseNormalSpace X := collectionwise_of_strongCollectionwise
  exact hnp Nagami.paracompact

/-- Resolution of `TBE-OP-10604`: every linearly orderable realcompact space is metacompact. -/
theorem not_curated100Frontier10604 : ¬ Curated100Frontier10604 := by
  rintro ⟨X, _, hord, hreal, hnm⟩
  have : ParacompactSpace X := paracompact_of_orderable_realcompact hord hreal
  exact hnm inferInstance

/-- Resolution of `TBE-OP-10832`: every completely metrizable scattered space is
linearly orderable. -/
theorem not_curated100Frontier10832 : ¬ Curated100Frontier10832 := by
  rintro ⟨X, _, hcm, hsc, hno⟩
  have := hcm
  have := hsc
  have : TopologicalSpace.MetrizableSpace X := metrizableSpace_of_isCompletelyMetrizableSpace
  have : ParacompactSpace X := paracompactSpace_of_pseudoMetrizableSpace
  have : UltranormalSpace X := ultra_of_scattered
  have : UltraparacompactSpace X := ultraparacompact_of_ultranormal
  exact hno OrderedPartition.orderable

/-- Resolution of `TBE-OP-10951`: every completely metrizable space of cardinality `< 𝔠` is
linearly orderable. -/
theorem not_curated100Frontier10951 : ¬ Curated100Frontier10951 := by
  rintro ⟨X, _, hcard, hcm, hno⟩
  have := hcm
  exact hno (orderable_of_card_lt_continuum_metrizable hcard
    metrizableSpace_of_isCompletelyMetrizableSpace)

/-- Resolution of `TBE-OP-10956`: every metrizable space of cardinality `< 𝔠` is
linearly orderable. -/
theorem not_curated100Frontier10956 : ¬ Curated100Frontier10956 := by
  rintro ⟨X, _, hcard, hmet, hno⟩
  exact hno (orderable_of_card_lt_continuum_metrizable hcard hmet)

/-- Resolution of `TBE-OP-11154`: the closed-point wedge of the Boolean incidence space and the
Sierpiński space is Noetherian, rigid, and not locally path-connected. -/
theorem curated100Frontier11154 : Curated100Frontier11154 := by
  let X₁ := Spaces.Incidence.Model.X Spaces.Incidence.boolean
  have hnoeth₁ : TopologicalSpace.NoetherianSpace X₁ := Spaces.Incidence.noetherian
  have hfin₁ : ¬ Finite X₁ := Spaces.Incidence.Model.not_finite Spaces.Incidence.boolean
  have huniq₁ : UniquelyHomogeneousSpace X₁ :=
    Spaces.Incidence.unique Spaces.Incidence.boolean.sharp
  have hne₁ : Nonempty X₁ := by
    by_contra h
    rw [not_nonempty_iff] at h
    exact hfin₁ inferInstance
  have hcp₁ : HasClosedPoint X₁ := hasClosedPoint_of_t1Space
  have halm₂ : AlmostDiscreteSpace Prop := sierpinski_almost
  have hdoor₂ : DoorSpace Prop := DoorSpace.of_almostDiscrete
  have hcp₂ : HasClosedPoint Prop := DoorSpace.hasClosedPoint
  have hultra₂ : UltraconnectedSpace Prop := by
    have hdisp : HasDispersionPoint Prop := DispersionExamples.sierpinski_dispersion
    have hconn : PreconnectedSpace Prop := inferInstance
    have hultp : UltraparacompactSpace Prop := sierpinski_ultra
    have hnotd : ¬ DiscreteTopology Prop := AlmostDiscreteSpace.not_discreteTopology
    have : UltranormalSpace Prop := Classical.byContradiction fun hn ↦
      @ForbiddenTriples.f7_1 Prop _ inferInstance hn
    exact ultraconnected_of_connected_ultranormal
  have hrig₂ : RigidSpace Prop := HomeoGroups.sierpinski_rigid
  refine ⟨ClosedPointWedge X₁ Prop, inferInstance, ?_, ?_, ?_⟩
  · exact (Factors.ClosedCover.wedge (X := X₁) (Y := Prop)).noetherian_iff.mpr
      ⟨hnoeth₁, inferInstance⟩
  · exact ClosedPointWedge.rigid_of_unique
  · intro hlpc
    have hlpc₁ : LocallyPathConnectedSpace X₁ :=
      (ClosedPointWedge.locallyPathConnectedSpace_iff.mp hlpc).1
    have hopc₁ : LocalHomotopy.OpenPathComponents X₁ := LocalHomotopy.paths_of_local
    have hdisc₁ : DiscreteTopology X₁ :=
      Classical.byContradiction (@ForbiddenTriples.a2_1 X₁ _ hopc₁ inferInstance)
    have hlf₁ : LocallyFiniteSpace X₁ := LocallyFiniteSpace.of_discrete
    have hanti₁ : AnticompactSpace X₁ := LocallyFiniteSpace.anticompact
    have hcomp₁ : CompactSpace X₁ := inferInstance
    exact hfin₁ AnticompactSpace.finite

/-- Resolution of `TBE-OP-11219`: the uniform-height cone over the cofinite topology on
`Set (Set ℝ)` is embedded-arc-connected, hereditarily Lindelöf, and has weight exceeding `𝔠`. -/
theorem curated100Frontier11219 : Curated100Frontier11219 := by
  have hcof : HasCofiniteTopology (CofiniteTopology (Set (Set ℝ))) := HasCofiniteTopology.canonical
  have hnoeth : TopologicalSpace.NoetherianSpace (CofiniteTopology (Set (Set ℝ))) :=
    HasCofiniteTopology.noetherian
  have hhl : HereditarilyLindelofSpace (CofiniteTopology (Set (Set ℝ))) :=
    SizeTwoGapResolutions.hereditarilyLindelofSpace_of_noetherian
  have hbig : ¬ (Cardinal.mk (CofiniteTopology (Set (Set ℝ))) ≤ 2 ^ Cardinal.continuum) :=
    HasCofiniteTopology.doublePower_card
  refine ⟨UniformCone (CofiniteTopology (Set (Set ℝ))), inferInstance, ?_, ?_, ?_⟩
  · exact SatW1.uniformCone_embeddedArcs_connected_iff.mpr inferInstance
  · exact SatW1.uniformCone_hereditarilyLindelofSpace_iff.mpr hhl
  · intro hw
    have harc : ArcConnectedSpace (UniformCone (CofiniteTopology (Set (Set ℝ)))) :=
      SatW1.uniformCone_embeddedArcs_connected_iff.mpr inferInstance
    have : T1Space (UniformCone (CofiniteTopology (Set (Set ℝ)))) := EmbeddedArcs.t1
    have hle : Cardinal.mk (UniformCone (CofiniteTopology (Set (Set ℝ)))) ≤
        2 ^ Cardinal.continuum :=
      CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum
    exact hbig (GapTransfers.cardinalityAtMostTwoToContinuum_uniformCone_iff.mp hle)

end TopologyByExample.OpenProblems.Resolved.QueryEngineBatch01
