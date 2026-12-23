/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.ForbiddenTriples.Generated.Exclusions2
public import TopologyByExample.ForbiddenTriples.LocalPaths
public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
public import TopologyByExample.Theorems.Consolidated.Sweep29
public import TopologyByExample.Theorems.Consolidated.Sweep30Part04
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.OpenProblemTheorems
public import TopologyByExample.Theorems.PeanoRecognitionFundamental
public import TopologyByExample.Theorems.PolishCdhComponents
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.ProductNonGroup
public import TopologyByExample.Theorems.ProductOpenComponents
public import TopologyByExample.Theorems.ProductZeroDimDimension

/-!
# The plane with rational pairs removed times the Cantor set

Let `P` be the plane with its rational points removed. It is a connected homogeneous Polish space
of dimension one that admits no topological group structure. The product of `P` with the Cantor set
keeps these properties apart from connectedness. It is not countable dense homogeneous, since a
second countable homogeneous countable dense homogeneous space that is not totally disconnected has
open components, and the components of the product are not open.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions.IrrationalPlaneTimesCantor

local notation "P" => IrrationalCoordinatePlane

/-- The plane with rational pairs removed is homogeneous. -/
theorem homogeneousSpace_plane : HomogeneousSpace P :=
  have := Sweep30F1Witnesses.irrPlane_cdh
  have : OpenOrbitsSpace P := OpenProblemTheorems.openOrbitsSpace_of_secondCountable_cdh
  HomeoGroups.openOrbits_connected_homogeneous

/-- The plane with rational pairs removed admits no topological group structure. Otherwise its
fundamental group would be abelian, which would make it a one-dimensional manifold, hence
σ-compact. -/
theorem not_admitsTopologicalGroupStructure_plane : ¬ AdmitsTopologicalGroupStructure P := by
  intro
  have := homogeneousSpace_plane
  have := Sweep29FIrrationalPlane.dimAtMostOne
  have : AbelianFundamentalGroupSpace P := admitsTopologicalGroupStructure_abelianFundamentalGroup
  exact ForbiddenTriples.T478 P PolishSpaces.charts_of_homogeneous_abelian inferInstance
    IrrationalCoordinatePlane.not_sigmaCompactSpace

/-- The plane with rational pairs removed is not totally disconnected. -/
theorem not_totallyDisconnectedSpace_plane : ¬ TotallyDisconnectedSpace P := fun _ ↦
  PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet inferInstance

/-- The Cantor set is homogeneous. -/
theorem homogeneousSpace_cantor : HomogeneousSpace (ℕ → Bool) :=
  have := PolishSpaces.bool_admitsTopologicalGroupStructure
  have := PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous (X := Bool)
  have := PolishSpaces.bihomogeneous_homogeneous (X := Bool)
  PolishSpaces.piNat_homogeneous

/-- TBE-OP-11611: some homogeneous Polish space of dimension at most one contains a nonconstant
path, is not countable dense homogeneous and admits no topological group structure. -/
theorem polishObstructionRowMUA11611 : FrontierMined.PolishObstructionRowMUA11611 := by
  have := homogeneousSpace_plane
  have := Sweep29FIrrationalPlane.dimAtMostOne
  have := homogeneousSpace_cantor
  have hH : HomogeneousSpace ((ℕ → Bool) × P) := PolishSpaces.prod_homogeneous
  refine ⟨(ℕ → Bool) × P, inferInstance, inferInstance, inferInstance, fun h ↦ ?_, hH,
    fun _ ↦ ?_, fun h ↦ not_admitsTopologicalGroupStructure_plane
      (product_connected_nongroup.2 inferInstance inferInstance h),
    ProductZeroDimDimension.dimAtMostOne_prod_zeroDimensional⟩
  · have := (totallyPathDisconnectedSpace_prod_iff.1 h).2
    have := TotallyPathDisconnectedSpace.discreteTopology (X := P)
    exact IrrationalCoordinatePlane.not_weaklyLocallyCompactSpace inferInstance
  · have h := PolishSpaces.homogeneous_cdh_openComponents (X := (ℕ → Bool) × P) fun h ↦
      not_totallyDisconnectedSpace_plane (totallyDisconnectedSpace_prod_iff.1 h).2
    exact ForbiddenTriples.a2_2 (ℕ → Bool) (LocalHomotopy.openComponents_prod_iff.1 h).1
      inferInstance fun hd ↦ not_subsingleton Bool (discreteTopology_pi_nat_iff.1 hd)

end TopologyByExample.OpenProblems.Solutions.IrrationalPlaneTimesCantor
