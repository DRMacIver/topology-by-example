/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedGHI
import TopologyByExample.Spaces.BingExampleHCone
import TopologyByExample.Spaces.IrrationalCoordinateProperties
import TopologyByExample.Spaces.PengWuVec
import TopologyByExample.Spaces.UpperRationalRay
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Consolidated.Sweep29
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.GraphRecognition
import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishSpacesPlaneValues
import TopologyByExample.Theorems.TotallyDisconnectedConeFixedPoint

/-!
# Six existence questions witnessed by four spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Topology

namespace TopologyByExample.OpenProblems.Resolved.ConnectedAndConeWitnesses

open FrontierMined TotallyDisconnectedConeFixedPoint

/-- TBE-OP-2981. The Peng–Wu vector space is a locally connected L-space. -/
theorem locallyConnectedLSpace : PearlTopologyProceedings2.NyikosSurveyELocallyConnectedLSpaceZfc :=
  have := PengWuVec.locallyArcConnected
  ⟨PengWuVec.Space, inferInstance, inferInstance, inferInstance, inferInstance,
    PengWuVec.hereditary, PengWuVec.not_separable⟩

/-- TBE-OP-5498. An abelian fundamental group would force the plane off the rational
grid to be a circle, contradicting noncompactness. -/
theorem irrationalPlane :
    PolishSpacesRowMUA4x147NotTotallyPathDisconnectedAndBihomogeneousAndNotAdHB9EF4D := by
  have := Solutions.Sweep29FIrrationalPlane.dimAtMostOne
  have := Solutions.Sweep29FIrrationalPlane.pathPreconnected
  refine ⟨IrrationalCoordinatePlane, inferInstance, ?_,
    Solutions.IrrationalPlaneSymmetry.bihomogeneous, inferInstance, inferInstance,
    inferInstance, ?_⟩
  · intro h
    have : AbelianFundamentalGroupSpace IrrationalCoordinatePlane :=
      admitsTopologicalGroupStructure_abelianFundamentalGroup
    have : KCSpace IrrationalCoordinatePlane := kcSpace_of_t2Space
    have : WeakHausdorffSpace IrrationalCoordinatePlane := weakHausdorff_of_kc
    obtain ⟨e⟩ := GraphRecognition.weak_abelian_circle IrrationalCoordinatePlane.not_hasCutPoint
    have := e.symm.compactSpace
    exact IrrationalCoordinatePlane.not_sigmaCompactSpace inferInstance
  · intro h
    exact not_subsingleton IrrationalCoordinatePlane TotallyPathDisconnectedSpace.subsingleton

/-- TBE-OP-10438. The closed base of the cone obstructs metacompactness. -/
theorem cone_not_metacompact : Curated100Frontier10438 :=
  ⟨BingExampleHCone.Space, inferInstance, fixedPointProperty_uniformCone,
    BingExampleHCone.perfectlyNormalSpace, BingExampleHCone.not_metacompactSpace⟩

/-- TBE-OP-10789. The cone over Bing's Example H fails countable tightness. -/
theorem cone_not_tight : Curated100Frontier10789 :=
  ⟨BingExampleHCone.Space, inferInstance, fixedPointProperty_uniformCone,
    BingExampleHCone.perfectlyNormalSpace, BingExampleHCone.not_countablyTightSpace⟩

/-- TBE-OP-10845. Sequential spaces have countable tightness. -/
theorem cone_not_sequential : Curated100Frontier10845 :=
  ⟨BingExampleHCone.Space, inferInstance, fixedPointProperty_uniformCone,
    BingExampleHCone.perfectlyNormalSpace,
    fun _ ↦ BingExampleHCone.not_countablyTightSpace CompactHausdorff.sequential_countablyTight⟩

/-- TBE-OP-11393. The nonseparable upper rational ray is strongly Choquet and hence Baire. -/
theorem upperRay : RankedTriple0599 := by
  have : HereditarilyConnectedSpace UpperRationalRay.X := IsUpper.hereditarilyConnectedSpace
  have := StronglyChoquetSpace.chain UpperRationalRay.not_separable
  exact ⟨UpperRationalRay.X, inferInstance, StronglyChoquetSpace.baire,
    fun _ ↦ UpperRationalRay.not_t1 inferInstance, UpperRationalRay.slh⟩

end TopologyByExample.OpenProblems.Resolved.ConnectedAndConeWitnesses
