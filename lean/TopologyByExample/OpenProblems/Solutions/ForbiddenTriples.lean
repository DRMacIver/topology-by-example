/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.ForbiddenTriples.LocalChains
import TopologyByExample.ForbiddenTriples.Separation
import TopologyByExample.ForbiddenTriples.SeparationRadial
import TopologyByExample.Spaces.BiconnectedGroups.Submetrizable
import TopologyByExample.Spaces.OpenLongRayUpper
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompatibleGroupSeparation
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.MediumCluster1MainClosures
import TopologyByExample.Theorems.ParaDirected
import TopologyByExample.Theorems.PseudoProperties
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.UltraconnectedMetacompact

/-!
# Catalogue consequences of the forbidden triples

A convergence test gives a radiality obstruction and a sequentiality theorem.
The contraction of a space with linearly ordered opens applies to the right order
topology on the integers. The open long ray with upper sets as opens gives
a nonseparable homogeneous example.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TripleConsequences

open FrontierMined ForbiddenTriples TopologicalSpace

/-- The biconnected group cannot be radial since it is submetrizable and not sequential. -/
theorem op7343 : Curated100Frontier7343 := by
  refine ⟨BiconnectedGroups.Example, inferInstance, inferInstance, inferInstance, fun hr ↦ ?_⟩
  apply r5_1 BiconnectedGroups.Example RadialMore.pseudo_radial
    (gdeltaPoints_of_gdeltaDiagonal gdeltaDiagonal_of_submetrizable)
  intro hs
  exact BiconnectedGroups.not_countablyTight_example CompactHausdorff.sequential_countablyTight

/-- A linearly orderable submetrizable space is sequential. -/
theorem op8860 : ¬ Curated100Frontier8860 := by
  rintro ⟨X, t, ho, hsub, hn⟩
  have : RadialSpace X := CompactHausdorff.linearlyOrderable_radial ho
  exact r5_1 X RadialMore.pseudo_radial
    (gdeltaPoints_of_gdeltaDiagonal gdeltaDiagonal_of_submetrizable) hn

/-- The topology of an Alexandrov topological group comes from a partition. -/
theorem op9483 : ¬ Curated100Frontier9483 := by
  rintro ⟨X, t, hg, ha, hn⟩
  have : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  have : R0Space X := r0Space_of_regularSpace
  have : PartitionTopologySpace X := PartitionTopologySpace.of_alexandrov_r0
  exact f11_2 X PartitionTopologySpace.pseudoMetrizable hn

section Integers

local notation "Z" => RightOrderIntegers

attribute [local instance] RightOrderIntegers.preirreducibleSpace
  RightOrderIntegers.ultraconnectedSpace RightOrderIntegers.uniquelyHomogeneous
  MediumCluster1MainClosures.RightOrderIntegers.completelyNormalSpace
  MediumCluster1MainClosures.RightOrderIntegers.secondCountableTopology

private theorem homogeneous : HomogeneousSpace Z :=
  HomeoGroups.uniquelyHomogeneous_homogeneous

private theorem contract : ContractibleSpace Z := by
  by_contra hn
  exact a8_1 Z hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace
    (not_isEmpty_iff.mpr inferInstance) hn

private theorem simple : SimplyConnectedSpace Z := by
  have := contract
  exact CWComplexes.contractible_simplyConnected

private theorem notMeta : ¬ MetacompactSpace Z := by
  intro h
  exact RightOrderIntegers.not_compact compactSpace_of_ultraconnectedSpace_of_metacompactSpace

private theorem notCountMeta : ¬ CountablyMetacompactSpace Z := by
  intro h
  exact notMeta metacompactSpace_of_lindelofSpace_of_countablyMetacompactSpace

private theorem notPara : ¬ ParacompactSpace Z := by
  intro h
  exact RightOrderIntegers.not_compact compactSpace_of_paracompact_hyperconnected

private theorem notCountPara : ¬ CountablyParacompactSpace Z := by
  intro h
  exact notPara paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace

/-- The right order topology is contractible and homogeneous but not paracompact. -/
theorem op9519 : Curated100Frontier9519 :=
  ⟨Z, inferInstance, contract, homogeneous, notPara⟩

/-- Homogeneity and simple connectedness need not give countable paracompactness. -/
theorem op9817 : Curated100Frontier9817 :=
  ⟨Z, inferInstance, homogeneous, simple, notCountPara⟩

/-- Contractibility and homogeneity need not give countable metacompactness. -/
theorem op9847 : Curated100Frontier9847 :=
  ⟨Z, inferInstance, contract, homogeneous, notCountMeta⟩

/-- Contractibility and homogeneity need not give countable paracompactness. -/
theorem op10077 : Curated100Frontier10077 :=
  ⟨Z, inferInstance, contract, homogeneous, notCountPara⟩

/-- Contractibility and homogeneity need not give metacompactness. -/
theorem op10306 : Curated100Frontier10306 :=
  ⟨Z, inferInstance, contract, homogeneous, notMeta⟩

/-- Homogeneity and simple connectedness need not give countable metacompactness. -/
theorem op10382 : Curated100Frontier10382 :=
  ⟨Z, inferInstance, homogeneous, simple, notCountMeta⟩

end Integers

private theorem longUltra : UltraconnectedSpace OpenLongRayUpper := by
  have : HereditarilyConnectedSpace OpenLongRayUpper :=
    ClosedRayTopologies.hereditarilyConnectedSpace
  exact HereditarilyConnectedSpace.ultraconnectedSpace

private theorem longLarge : ¬ SeparableSpace OpenLongRayUpper :=
  ClosedRayTopologies.not_separableSpace (fun _ hs ↦ OpenLongRay.bddAbove_of_countable hs)

/-- The upper topology on the open long ray is not hereditarily separable. -/
theorem op10471 : Curated100Frontier10471 := by
  refine ⟨OpenLongRayUpper, inferInstance, OpenLongRayUpper.homogeneous, longUltra, fun h ↦ ?_⟩
  exact longLarge CompactHausdorff.hereditarilySeparable_separable

/-- The upper topology on the open long ray is homogeneous, ultraconnected and nonseparable. -/
theorem op10856 : Curated100Frontier10856 :=
  ⟨OpenLongRayUpper, inferInstance, OpenLongRayUpper.homogeneous, longUltra, longLarge⟩

end TopologyByExample.OpenProblems.Solutions.TripleConsequences
