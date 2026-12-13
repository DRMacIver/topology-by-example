/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Spaces.CompleteQBranchingTree.FixedPoint
import TopologyByExample.Spaces.CompleteQBranchingTree.Noncompact
import TopologyByExample.Operators.WedgeBlowUpCovering
import TopologyByExample.Theorems.CompactParacompactTransfers

/-!
# A Polish space with the fixed-point property from a wedge of three summands

Identify one point each of the Hilbert cube, the closed topologist's sine curve and the
complete rational-branching tree. Each summand has the fixed-point property, and retraction
to the summand containing the image of the common point proves it for the union. The cube
forces strong infinite-dimensionality, the tree prevents sigma-compactness, and the sine
curve prevents path connectivity and local connectivity.

This file was written by Codex (OpenAI's AI model) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions
open PolishSpaces FrontierMined

namespace FixedPointUnion

private abbrev Cube := ℕ → unitInterval
private abbrev Z := WedgeAt Cube ClosedTopologistsSineCurve 0 ClosedTopologistsSineCurve.origin
private abbrev W := WedgeAt Z BranchingTree.Space WedgeAt.glue (BranchingTree.point [] 0)

private instance : IsCompletelyMetrizableSpace Z :=
  (WedgeAt.isCompletelyMetrizableSpace_iff isClosed_singleton isClosed_singleton).mpr
    ⟨inferInstance, ClosedTopologistsSineCurve.isCompletelyMetrizableSpace⟩

private instance : SecondCountableTopology Z :=
  (WedgeAt.secondCountableTopology_iff isClosed_singleton isClosed_singleton).mpr
    ⟨inferInstance, inferInstance⟩

private instance : IsCompletelyMetrizableSpace W :=
  (WedgeAt.isCompletelyMetrizableSpace_iff isClosed_singleton isClosed_singleton).mpr
    ⟨inferInstance, inferInstance⟩

private instance : SecondCountableTopology W :=
  (WedgeAt.secondCountableTopology_iff isClosed_singleton isClosed_singleton).mpr
    ⟨inferInstance, inferInstance⟩

private instance : CompactSpace Z := WedgeAt.compactSpace_iff.mpr ⟨inferInstance, inferInstance⟩

private theorem fpp : FixedPointProperty W := wedgeAt_fixedPointProperty_iff.mpr
  ⟨wedgeAt_fixedPointProperty_iff.mpr ⟨fixedPointProperty_hilbertCube,
    closedSineCurve_fixedPointProperty⟩, BranchingTree.fixedPointProperty⟩

private theorem not_sigmaCompact : ¬SigmaCompactSpace W := fun h ↦
  BranchingTree.not_sigmaCompact (WedgeAt.sigmaCompactSpace_iff.mp h).2

private theorem not_compact : ¬CompactSpace W := fun _ ↦ not_sigmaCompact inferInstance

private theorem not_locallyCompact : ¬LocallyCompactSpace W :=
  fun _ ↦ not_sigmaCompact inferInstance

private theorem not_path : ¬PathPreconnectedSpace W := fun h ↦
  ClosedTopologistsSineCurve.not_pathPreconnectedSpace
    (WedgeAt.pathPreconnectedSpace_iff.mp (WedgeAt.pathPreconnectedSpace_iff.mp h).1).2

private theorem not_contractible : ¬ContractibleSpace W :=
  fun _ ↦ not_path contractible_pathPreconnected

private theorem not_locallyConnected : ¬LocallyConnectedSpace W := by
  intro h
  have hZ := ((WedgeAt.locallyConnectedSpace_iff isClosed_singleton isClosed_singleton).mp h).1
  exact ClosedTopologistsSineCurve.not_locallyConnectedSpace
    (((WedgeAt.locallyConnectedSpace_iff isClosed_singleton isClosed_singleton).mp hZ).2)

private theorem not_dispersion : ¬HasCountableDispersionSet W := by
  intro h
  have hZ := ((wedgeAt_hasCountableDispersionSet_iff isClosed_singleton isClosed_singleton).mp h).1
  exact hilbertCube_not_hasCountableDispersionSet
    (((wedgeAt_hasCountableDispersionSet_iff isClosed_singleton isClosed_singleton).mp hZ).1)

private noncomputable def cubeInclusion : Cube → W := fun x ↦ WedgeAt.inl (WedgeAt.inl x)

private theorem cube_closed : IsClosedEmbedding cubeInclusion :=
  (WedgeAt.isClosedEmbedding_inl isClosed_singleton).comp
    (WedgeAt.isClosedEmbedding_inl isClosed_singleton)

private theorem not_finiteDimensional : ¬FiniteDimensionalSpace W := fun _ ↦
  not_finiteDimensionalSpace_hilbertCube (finiteDimensionalSpace_of_isClosedEmbedding cube_closed)

private theorem not_dimOne : ¬DimAtMostOneSpace W := fun _ ↦
  not_finiteDimensional dimAtMostOne_finiteDimensional

private theorem not_countableDimensional : ¬CountableDimensionalSpace W := by
  intro _
  let : CountableDimensionalSpace Cube :=
    countableDimensionalSpace_of_isEmbedding cube_closed.isEmbedding
  exact not_weaklyInfiniteDimensionalSpace_hilbertCube
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

private theorem not_biconnected : ¬BiconnectedSpace W := by
  intro _
  have hZ := (wedgeAt_punctiform_iff.mp (biconnected_t2_punctiform (X := W))).1
  have hQ := (wedgeAt_punctiform_iff.mp hZ).1
  have hs := hQ.out univ isCompact_univ isPreconnected_univ
  exact (zero_ne_one : (0 : Cube) ≠ 1) (hs (mem_univ _) (mem_univ _))

private theorem not_bihomogeneous : ¬BihomogeneousSpace W := by
  intro _
  let : HomogeneousSpace W := bihomogeneous_homogeneous
  have hnow := homogeneous_t2_not_locallyCompact_nowhereLocallyCompact not_locallyCompact
  let z : Z := WedgeAt.inl (1 : Cube)
  have hz : z ≠ WedgeAt.glue := by
    intro he
    exact one_ne_zero (WedgeAt.inl_injective (he.trans WedgeAt.inl_base.symm))
  let i : Z → W := WedgeAt.inl
  have hO : IsOpen (i '' ({WedgeAt.glue}ᶜ : Set Z)) :=
    WedgeAt.isOpen_image_inl_of_notMem isClosed_singleton.isOpen_compl (by simp)
  have hmem : i z ∈ interior (range i) := mem_interior_iff_mem_nhds.mpr
    (Filter.mem_of_superset (hO.mem_nhds (mem_image_of_mem i hz)) (image_subset_range _ _))
  exact (hnow.out _ (isCompact_range WedgeAt.continuous_inl) ▸ hmem : i z ∈ (∅ : Set W))

/-- The noncompact wedge has the fixed-point property and no countable dispersion set. -/
public theorem _root_.TopologyByExample.OpenProblems.Solutions.TbeOp5364.proved :
    PolishSpacesRowMUA3x009NotHasCountableDispersionSetAndFixedPointPropertyAHF557BD :=
  ⟨W, inferInstance, not_compact, inferInstance, fpp, not_dispersion, inferInstance⟩

/-- The wedge fails local connectedness and has covering dimension greater than one. -/
public theorem _root_.TopologyByExample.OpenProblems.Solutions.TbeOp5373.proved :
    PolishSpacesRowMUA3x018NotLocallyConnectedAndFixedPointPropertyAndNotDimAH9C2BD5 :=
  ⟨W, inferInstance, inferInstance, not_dimOne, fpp, not_locallyConnected, inferInstance⟩

/-- The wedge is neither biconnected nor sigma-compact. -/
public theorem _root_.TopologyByExample.OpenProblems.Solutions.TbeOp5385.proved :
    PolishSpacesRowMUA3x032NotBiconnectedAndFixedPointPropertyAndNotSigmaCompact :=
  ⟨W, inferInstance, not_biconnected, inferInstance, fpp, inferInstance, not_sigmaCompact⟩

/-- The wedge has the fixed-point property, is not contractible, and is not finite-dimensional. -/
public theorem _root_.TopologyByExample.OpenProblems.Solutions.TbeOp5421.proved :
    PolishSpacesRowMUA3x069NotContractibleAndFixedPointPropertyAndNotFiniteDiH6C066C :=
  ⟨W, inferInstance, inferInstance, not_contractible, not_finiteDimensional, fpp,
    inferInstance⟩

/-- The noncontractible fixed-point witness is not countable-dimensional. -/
public theorem _root_.TopologyByExample.OpenProblems.Solutions.TbeOp5480.proved :
    PolishSpacesRowMUA3x129NotContractibleAndFixedPointPropertyAndNotCountablHD924BE :=
  ⟨W, inferInstance, inferInstance, not_contractible, not_countableDimensional, fpp,
    inferInstance⟩

/-- The wedge is not locally compact and does not admit a countable dispersion set. -/
public theorem _root_.TopologyByExample.OpenProblems.Solutions.TbeOp5481.proved :
    PolishSpacesRowMUA3x130NotHasCountableDispersionSetAndFixedPointPropertyAH3369A1 :=
  ⟨W, inferInstance, inferInstance, fpp, not_dispersion, not_locallyCompact, inferInstance⟩

/-- The fixed-point witness is not contractible or bihomogeneous and has dimension greater than
one. -/
public theorem _root_.TopologyByExample.OpenProblems.Solutions.TbeOp5505.proved :
    PolishSpacesRowMUA4x154NotContractibleAndFixedPointPropertyAndNotBihomogeH1D646B :=
  ⟨W, inferInstance, not_bihomogeneous, inferInstance, not_contractible, not_dimOne, fpp,
    inferInstance⟩

/-- The fixed-point witness is neither path connected nor sigma-compact. -/
public theorem _root_.TopologyByExample.OpenProblems.Solutions.TbeOp5511.proved :
    PolishSpacesRowMUA3x160NotPathConnectedAndFixedPointPropertyAndNotSigmaCompact :=
  ⟨W, inferInstance, inferInstance, fpp, not_path, inferInstance, not_sigmaCompact⟩

/-- The fixed-point witness is not path connected and has covering dimension greater than one. -/
public theorem _root_.TopologyByExample.OpenProblems.Solutions.TbeOp5512.proved :
    PolishSpacesRowMUA3x161NotPathConnectedAndFixedPointPropertyAndNotDimAtMostOne :=
  ⟨W, inferInstance, inferInstance, not_dimOne, fpp, not_path, inferInstance⟩

/-- The fixed-point witness is not finite-dimensional and fails local connectedness. -/
public theorem _root_.TopologyByExample.OpenProblems.Solutions.TbeOp5513.proved :
    PolishSpacesRowMUA3x162NotLocallyConnectedAndFixedPointPropertyAndNotFiniHA117B4 :=
  ⟨W, inferInstance, inferInstance, not_finiteDimensional, fpp, not_locallyConnected,
    inferInstance⟩

end FixedPointUnion
end TopologyByExample.OpenProblems.Solutions
