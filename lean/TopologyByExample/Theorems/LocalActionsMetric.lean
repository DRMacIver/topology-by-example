/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalActionsOrder
public import Mathlib.Topology.Metrizable.Basic
import TopologyByExample.Spaces.QuasicomponentPairs
import TopologyByExample.Theorems.CdhPairsComponents
import TopologyByExample.Theorems.ExistingCharacterisations
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.LocalActions
import all TopologyByExample.Theorems.LocalActionsSwaps
import TopologyByExample.Theorems.PuncturedPlane
import TopologyByExample.Theorems.SparseTwin006
import TopologyByExample.Theorems.TriageBatch4Theorems

/-!
# Interchanging points in strongly locally homogeneous spaces

Connected metrizable or separable T₁ spaces in this class are strongly two-homogeneous. Either the
complement of a point remains connected, or the order from the cuts gives
a locally compact space, separable in the metrizable case and hence
homeomorphic to the line.
In a homogeneous space we can also exchange points in different components.
Without metrizability, failure of bihomogeneity forces local compactness
and continuity of the compact-open group operations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X] [MetrizableSpace X] [StronglyLocallyHomogeneousSpace X]

omit [MetrizableSpace X] in
/-- Every separable T₁ strongly locally homogeneous cut-point space is a real line. -/
public theorem realLine_of_separable_slh_cutPoint [T1Space X] [SeparableSpace X] [CutPointSpace X] :
    Nonempty (X ≃ₜ ℝ) := by
  obtain ⟨o, ho⟩ := linearlyOrderable_of_slh_cutPoint (X := X)
  have : OpenOrbitsSpace X := slh_openOrbits
  have : HomogeneousSpace X := openOrbits_connected_homogeneous
  exact Characterisations.connected_separable_lots_homogeneous_nontrivial ⟨o, ho⟩
    fun _ ↦ CutPointSpace.cut (Classical.arbitrary X)
      (Set.Subsingleton.isPreconnected Set.subsingleton_of_subsingleton)

/-- Every metrizable strongly locally homogeneous cut-point space is a real line. -/
public theorem realLine_of_metrizable_slh_cutPoint [CutPointSpace X] : Nonempty (X ≃ₜ ℝ) := by
  obtain ⟨o, ho⟩ := linearlyOrderable_of_slh_cutPoint (X := X)
  have : LocallyCompactSpace X := locallyCompactSpace_of_preconnectedSpace_orderTopology
  have : SigmaCompactSpace X := connected_locallyCompact_metrizable_sigmaCompact
  have : SecondCountableTopology X := by
    let _ := metrizableSpaceMetric X
    exact EMetric.secondCountable_of_sigmaCompact X
  exact realLine_of_separable_slh_cutPoint

omit [MetrizableSpace X] in
/-- Strong local homogeneity implies strong two-homogeneity on connected
separable T₁ spaces. -/
public theorem stronglyTwoHomogeneous_of_separable_slh [T1Space X] [SeparableSpace X]
    [PreconnectedSpace X] :
    StronglyTwoHomogeneousSpace X := by
  by_cases h : CutPointSpace X
  · obtain ⟨e⟩ := realLine_of_separable_slh_cutPoint (X := X)
    exact (Homeomorph.stronglyTwoHomogeneousSpace_iff e).mpr real_stronglyTwoHomogeneous
  exact stronglyTwoHomogeneous_of_not_cutPointSpace h

/-- Strong local homogeneity implies strong two-homogeneity on connected
metrizable spaces. -/
public theorem stronglyTwoHomogeneous_of_metrizable_slh [PreconnectedSpace X] :
    StronglyTwoHomogeneousSpace X := by
  by_cases h : CutPointSpace X
  · obtain ⟨e⟩ := realLine_of_metrizable_slh_cutPoint (X := X)
    exact (Homeomorph.stronglyTwoHomogeneousSpace_iff e).mpr real_stronglyTwoHomogeneous
  exact stronglyTwoHomogeneous_of_not_cutPointSpace h

omit [MetrizableSpace X] in
private theorem openComponents_of_not_bihomogeneous [T1Space X] [HomogeneousSpace X]
    (hb : ¬BihomogeneousSpace X) : LocalHomotopy.OpenComponents X := by
  apply openComponents_of_homogeneous_slh
  intro h
  apply hb
  have : ConnectedQuasicomponents X := StronglyLocallyHomogeneousSpace.connectedQuasicomponents
  constructor
  intro x y
  by_cases he : x = y
  · exact ⟨Homeomorph.refl X, he, he.symm⟩
  obtain ⟨f, rfl⟩ := HomogeneousSpace.out x y
  have hn : f x ∉ connectedComponent x := fun hx ↦
    he ((totallyDisconnectedSpace_iff_connectedComponent_subsingleton.mp h x)
      mem_connectedComponent hx)
  obtain ⟨U, hu, hx, hy⟩ := ConnectedQuasicomponents.out hn
  exact swap_of_clopen f x U hu hx hy

omit [MetrizableSpace X] in
/-- Homogeneous separable T₁ strongly locally homogeneous spaces are bihomogeneous. -/
public theorem bihomogeneous_of_separable_homogeneous_slh [T1Space X] [SeparableSpace X]
    [HomogeneousSpace X] :
    BihomogeneousSpace X := by
  by_contra hb
  have ho := LocalHomotopy.components_iff.mp (openComponents_of_not_bihomogeneous hb)
  apply hb
  refine PolishSpaces.bihomogeneous_of_open_components ho fun x ↦ ?_
  have : PreconnectedSpace (connectedComponent x) :=
    Subtype.preconnectedSpace isPreconnected_connectedComponent
  have : StronglyLocallyHomogeneousSpace (connectedComponent x) := slh_open (ho x)
  have : SeparableSpace (connectedComponent x) := (ho x).isOpenEmbedding_subtypeVal.separableSpace
  have : StronglyTwoHomogeneousSpace (connectedComponent x) :=
    stronglyTwoHomogeneous_of_separable_slh
  exact stronglyTwoHomogeneous_bihomogeneous

/-- Homogeneous metrizable strongly locally homogeneous spaces are bihomogeneous. -/
public theorem bihomogeneous_of_metrizable_homogeneous_slh [HomogeneousSpace X] :
    BihomogeneousSpace X := by
  by_contra hb
  have ho := LocalHomotopy.components_iff.mp (openComponents_of_not_bihomogeneous hb)
  apply hb
  refine PolishSpaces.bihomogeneous_of_open_components ho fun x ↦ ?_
  have : PreconnectedSpace (connectedComponent x) :=
    Subtype.preconnectedSpace isPreconnected_connectedComponent
  have : StronglyLocallyHomogeneousSpace (connectedComponent x) := slh_open (ho x)
  have : StronglyTwoHomogeneousSpace (connectedComponent x) :=
    stronglyTwoHomogeneous_of_metrizable_slh
  exact stronglyTwoHomogeneous_bihomogeneous

omit [MetrizableSpace X] in
/-- If a homogeneous strongly locally homogeneous T₁ space is not bihomogeneous,
its compact-open homeomorphism group is a topological group. -/
public theorem compactOpen_of_homogeneous_slh_not_bihomogeneous [T1Space X] [HomogeneousSpace X]
    (hb : ¬BihomogeneousSpace X) : CompactOpenHomeoGroup X := by
  have : T2Space X := by_contra fun h ↦ hb (NonHausdorff.bihomogeneousSpace h)
  have ho := openComponents_of_not_bihomogeneous hb
  have hop := LocalHomotopy.components_iff.mp ho
  obtain ⟨x, hx⟩ : ∃ x : X, CutPointSpace (connectedComponent x) := by
    by_contra! h
    apply hb
    refine PolishSpaces.bihomogeneous_of_open_components hop fun z ↦ ?_
    have : PreconnectedSpace (connectedComponent z) :=
      Subtype.preconnectedSpace isPreconnected_connectedComponent
    have : StronglyLocallyHomogeneousSpace (connectedComponent z) := slh_open (hop z)
    have : StronglyTwoHomogeneousSpace (connectedComponent z) :=
      stronglyTwoHomogeneous_of_not_cutPointSpace (h z)
    exact stronglyTwoHomogeneous_bihomogeneous
  have : StronglyLocallyHomogeneousSpace (connectedComponent x) := slh_open (hop x)
  obtain ⟨o, ord⟩ := linearlyOrderable_of_slh_cutPoint (X := connectedComponent x)
  have : LocallyCompactSpace (connectedComponent x) :=
    locallyCompactSpace_of_preconnectedSpace_orderTopology
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds (⟨x, mem_connectedComponent⟩ : connectedComponent x)
  have hc : IsCompact (Subtype.val '' K) := hk.image continuous_subtypeVal
  have hm : Subtype.val '' K ∈ 𝓝 x := (hop x).isOpenMap_subtypeVal.image_mem_nhds hn
  have : WeaklyLocallyCompactSpace X := by
    constructor
    intro y
    obtain ⟨e, rfl⟩ := HomogeneousSpace.out x y
    exact ⟨_, hc.image e.continuous, e.isOpenMap.image_mem_nhds hm⟩
  have : LocallyConnectedSpace X := StronglyLocallyHomogeneousSpace.locallyConnected ho
  exact locallyCompact_locallyConnected_t2_compactOpenHomeoGroup

end TopologyByExample.HomeoGroups
