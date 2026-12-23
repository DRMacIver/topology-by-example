/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.Spaces.BlockShiftLabels
public import TopologyByExample.Spaces.BranchLimits
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.UpperSignsMore
public import TopologyByExample.Theorems.AttachLimits
public import TopologyByExample.Theorems.AveragedCones
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryFrontierTheorems
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.FactorTransfers
public import TopologyByExample.Theorems.FilteredOrbits
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PairLoops
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PseudonormalClosedPoints
public import TopologyByExample.Theorems.QuasiSoberCompactOpenBasis
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.TinyBundle027
public import TopologyByExample.Theorems.TinyBundle030
public import TopologyByExample.Theorems.TinyBundle049

/-!
# Four triples of properties realised by known spaces

A pseudocompact zero-dimensional space that is not countably metacompact, a homogeneous
semiregular space that is not quasi-sober, a normal space with a basis of compact open sets and
infinite fundamental group, and an infinite-dimensional locally countable pseudonormal space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions.RecordedTriples

/-- TBE-OP-10532: some pseudocompact zero-dimensional space is not countably metacompact. -/
theorem curated100Frontier10532 : FrontierMined.Curated100Frontier10532 :=
  ⟨BranchLimits.Space, inferInstance, BranchLimits.pseudocompactSpace, inferInstance,
    BranchLimits.not_countablyMetacompact⟩

/-- TBE-OP-11395: some homogeneous semiregular space is not quasi-sober. A quasi-sober
homogeneous space is R₀, and an Alexandrov R₀ space is zero-dimensional, so its fundamental
groups are trivial. The space of partial signs with the upper topology is a homogeneous Alexandrov
space with a fundamental group of order two. -/
theorem rankedTriple0602 : FrontierMined.RankedTriple0602 := by
  have := UpperSigns.homogeneous
  have := UpperSigns.alexandrov
  refine ⟨UpperSigns.Space, inferInstance, UpperSigns.homogeneous, fun _ ↦ ?_,
    UpperSigns.semiregular⟩
  have := SatF.wellFilteredSpace_of_quasiSober (X := UpperSigns.Space)
  have := HomeoGroups.homogeneous_openOrbits (X := UpperSigns.Space)
  have := OpenOrbitsSpace.r0_of_wellFiltered (X := UpperSigns.Space)
  have := zeroDimensional_of_alexandrov_r0 (X := UpperSigns.Space)
  exact UpperSigns.not_torsionFreeFundamentalGroup LocalHomotopy.torsionFree_of_zeroDimensional

/-- TBE-OP-11418: some normal space with a basis of compact open sets has an infinite
fundamental group. A nonempty aspherical space with finite fundamental group does not have Euler
characteristic zero. -/
theorem rankedTriple0668 : FrontierMined.RankedTriple0668 := by
  have := BlockShiftLabels.nonempty
  have := BlockShiftLabels.countable
  have := BlockShiftLabels.quasiSober
  have := BlockShiftLabels.locallyCompact
  have := BlockShiftLabels.aspherical
  have := BlockShiftLabels.ultraconnected
  have := SatF.wellFilteredSpace_of_quasiSober (X := BlockShiftLabels.Space)
  exact ⟨BlockShiftLabels.Space, inferInstance,
    prespectralSpace_of_countable_of_wellFiltered_of_locallyCompact,
    fun _ ↦ AveragedCones.not_euler BlockShiftLabels.eulerZero, UltraconnectedSpace.normalSpace⟩

/-- The left ray topology on `ω₁` has no closed point. -/
theorem not_hasClosedPoint_leftRay : ¬ HasClosedPoint LeftRay := fun _ ↦ by
  have : StronglyConnectedSpace LeftRay := PreirreducibleSpace.stronglyConnectedSpace
  have : UltraconnectedSpace LeftRay :=
    ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace
  have : CompactSpace LeftRay := compactSpace_of_ultraconnectedSpace_of_hasClosedPoint
  exact LeftRay.not_lindelofSpace inferInstance

/-- TBE-OP-11440: some locally countable pseudonormal space is not finite-dimensional. The
product of the left ray topology on `ω₁` with the cofinite topology on `ℕ` has no closed point,
which makes it pseudonormal. -/
theorem rankedTriple0741 : FrontierMined.RankedTriple0741 := by
  have := LeftRay.locallyCountable
  have : CountablyParacompactSpace LeftRay := CountablyParacompactSpace.of_countablyCompactSpace
  have : CountablyMetacompactSpace (LeftRay × CofiniteTopology ℕ) :=
    countablyMetacompactSpace_prod_compact
  have : LocallyCountableSpace (CofiniteTopology ℕ) := LocallyCountableSpace.of_countable
  refine ⟨LeftRay × CofiniteTopology ℕ, inferInstance, fun h ↦ ?_,
    LocallyCountableSpace.prod_iff.2 ⟨inferInstance, inferInstance⟩,
    pseudonormal_of_t0_countablyMetacompact_noClosedPoint fun _ ↦ not_hasClosedPoint_leftRay
      (Factors.Product.closedPoint (X := LeftRay) (Y := CofiniteTopology ℕ)).1⟩
  refine PolishSpaces.prod_not_finiteDimensional_of_right (fun _ ↦ ?_) h
  have : SoberSpace (CofiniteTopology ℕ) := soberSpace_of_t1_finiteDimensional
  exact DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace wellFilteredSpace_of_soberSpace

end TopologyByExample.OpenProblems.Solutions.RecordedTriples
