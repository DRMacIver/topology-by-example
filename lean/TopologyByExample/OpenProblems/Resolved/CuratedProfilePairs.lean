/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.EmbeddedArcs
import TopologyByExample.Theorems.HereditaryCovering
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.SparseTwin021
import TopologyByExample.Theorems.SparseTwin047
import TopologyByExample.Theorems.TinyBundle020
import TopologyByExample.Theorems.UniqueSequentialPaths

/-!
# Equivalent existence questions among the curated triples

Each pair admits exactly the same witnesses. In particular the Baire tests use
nonemptiness of the group, and the local compactness tests use well-filteredness
of biconnected spaces. The local arc argument is the one used in TBE-OP-9421.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CuratedProfilePairs

open FrontierMined PolishSpaces

variable {X : Type} [TopologicalSpace X]

private theorem category [h : AdmitsTopologicalGroupStructure X] :
    (¬ IsMeagre (univ : Set X)) ↔ BaireSpace X := by
  have : BihomogeneousSpace X := admitsTopologicalGroupStructure_bihomogeneous
  have : HomogeneousSpace X := bihomogeneous_homogeneous
  refine ⟨homogeneous_not_isMeagre_univ_baireSpace, fun _ ↦ ?_⟩
  obtain ⟨g, _⟩ := h.out
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty

/-- Biconnected group spaces, tested for meagreness or failure of the Baire property. -/
public theorem op7596 : Curated100Frontier7596 ↔ Curated100Frontier7347 := by
  constructor
  · rintro ⟨Y, t, hg, hb, hn⟩
    exact ⟨Y, t, hg, hb, mt category.mpr hn⟩
  rintro ⟨Y, t, hg, hb, hn⟩
  exact ⟨Y, t, hg, hb, mt category.mp hn⟩

/-- In a hereditarily separable group space the two hereditary cover tests coincide. -/
public theorem op8644 : Curated100Frontier8644 ↔ Curated100Frontier8596 := by
  constructor
  · rintro ⟨Y, t, hg, hs, hn⟩
    have : CompletelyRegularSpace Y := completelyRegularSpace_of_admitsGroup
    exact ⟨Y, t, hg, hs, fun _ ↦ hn
      CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact⟩
  rintro ⟨Y, t, hg, hs, hn⟩
  exact ⟨Y, t, hg, hs, fun _ ↦ hn
    hereditarilyLindelofSpace_of_hereditarilySeparableSpace_of_hereditarilyParacompactSpace⟩

/-- Extremally disconnected group spaces have the same category tests as in 7596. -/
public theorem op8993 : Curated100Frontier8993 ↔ Curated100Frontier8759 := by
  constructor
  · rintro ⟨Y, t, hg, he, hn⟩
    exact ⟨Y, t, hg, he, mt category.mpr hn⟩
  rintro ⟨Y, t, hg, he, hn⟩
  exact ⟨Y, t, hg, he, mt category.mp hn⟩

private theorem localTest [BiconnectedSpace X] :
    CoreCompactSpace X ↔ LocallyCompactSpace X := by
  have : WellFilteredSpace X := BiconnectedSpace.wellFilteredSpace
  exact ⟨fun _ ↦ locallyCompactSpace_of_wellFiltered_of_coreCompact,
    fun _ ↦ coreCompactSpace_of_locallyCompactSpace⟩

/-- Biconnected witnesses admitting a nonconstant continuous real function. -/
public theorem op9783 : Curated100Frontier9783 ↔ Curated100Frontier8945 := by
  constructor
  · rintro ⟨Y, t, hb, hc, hn⟩
    exact ⟨Y, t, hb, localTest.mp hc, hn⟩
  rintro ⟨Y, t, hb, hc, hn⟩
  exact ⟨Y, t, hb, localTest.mpr hc, hn⟩

/-- On spaces with KC square the two local path conditions agree. -/
public theorem op9868 : Curated100Frontier9868 ↔ Curated100Frontier9247 := by
  constructor
  · rintro ⟨Y, t, hk, hl, hn⟩
    have : KCSpace Y := kcSpace_of_kcSquare
    have : UniqueSequentialLimitsSpace Y := uniqueSequentialLimitsSpace_of_kcSpace
    exact ⟨Y, t, hk, .of_kcSpace
      locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace, hn⟩
  rintro ⟨Y, t, hk, hl, hn⟩
  have : LocallyInjectivelyPathConnectedSpace Y := EmbeddedArcs.local_arc
  exact ⟨Y, t, hk, inferInstance, hn⟩

end TopologyByExample.OpenProblems.Resolved.CuratedProfilePairs
