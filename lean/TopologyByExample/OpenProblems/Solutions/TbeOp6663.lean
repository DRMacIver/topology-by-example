/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.RigidCubeQuotient.Properties
import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
import TopologyByExample.Theorems.CuratedPruningPass2
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.Realcompact

/-!
# TBE-OP-6663 and further properties of a rigid dyadic continuum

The labelled interval quotient has cardinality greater than the size of the power set of
the reals. Thus its weight exceeds the continuum. A dyadic compactum of this weight
contains an embedded copy of the Stone–Čech compactification of the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6663

open FrontierMined CompactHausdorff RigidCubeQuotient RigidCubeQuotient.Continuum

private abbrev X := RigidCubeQuotient.Continuum

private theorem no_weight : ¬WeightAtMostContinuum X := not_weightAtMostContinuum

private theorem no_sep : ¬SeparableSpace X := not_separableSpace

private theorem no_second : ¬SecondCountableTopology X := not_secondCountableTopology

private theorem beta : ContainsBetaNat X := containsBetaNat

private theorem no_seqCompact : ¬SeqCompactSpace X :=
  have : ContainsBetaNat X := beta
  containsBetaNat_t2_not_seqCompact

private theorem no_cn : ¬CompletelyNormalSpace X :=
  have : ContainsBetaNat X := beta
  containsBetaNat_not_completelyNormal

private theorem no_hp : ¬HereditarilyParacompactSpace X :=
  fun _ ↦ no_cn hereditarilyParacompact_t2_completelyNormal

private theorem no_ct : ¬CountablyTightSpace X :=
  have : ContainsBetaNat X := beta
  containsBetaNat_not_countablyTight

private theorem no_sequential : ¬SequentialSpace X :=
  fun _ ↦ no_ct sequential_countablyTight

private theorem no_frechet : ¬FrechetUrysohnSpace X :=
  fun _ ↦ no_sequential inferInstance

private theorem no_radial : ¬RadialSpace X :=
  have : ContainsBetaNat X := beta
  containsBetaNat_not_radialSpace

private theorem arc : InjectivelyPathConnectedSpace X := injectivelyPathConnectedSpace

private theorem local_arc : LocallyInjectivelyPathConnectedSpace X
    := locallyInjectivelyPathConnectedSpace

/-- TBE-OP-6663 follows from the labelled interval quotient. -/
theorem op6663 : Curated100Frontier6663 :=
  ⟨X, inferInstance, dyadic, rigid, no_second⟩

/-- TBE-OP-6788 follows from the labelled interval quotient. -/
theorem op6788 : Curated100Frontier6788 :=
  ⟨X, inferInstance, dyadic, rigid, no_sep⟩

/-- TBE-OP-6860 follows from the labelled interval quotient. -/
theorem op6860 : Curated100Frontier6860 :=
  ⟨X, inferInstance, beta, dyadic, rigid⟩

/-- TBE-OP-6916 follows from the labelled interval quotient. -/
theorem op6916 : Curated100Frontier6916 :=
  ⟨X, inferInstance, dyadic, rigid, large.not_ge⟩

/-- TBE-OP-6952 follows from the labelled interval quotient. -/
theorem op6952 : Curated100Frontier6952 :=
  ⟨X, inferInstance, dyadic, rigid, no_seqCompact⟩

/-- TBE-OP-7235 follows from the labelled interval quotient. -/
theorem op7235 : Curated100Frontier7235 :=
  ⟨X, inferInstance, inferInstance, rigid, large.not_ge⟩

/-- TBE-OP-7379 follows from the labelled interval quotient. -/
theorem op7379 : Curated100Frontier7379 :=
  ⟨X, inferInstance, beta, inferInstance, rigid⟩

/-- TBE-OP-7426 follows from the labelled interval quotient. -/
theorem op7426 : Curated100Frontier7426 :=
  ⟨X, inferInstance, inferInstance, rigid, no_ct⟩

/-- TBE-OP-7949 follows from the labelled interval quotient. -/
theorem op7949 : Curated100Frontier7949 :=
  ⟨X, inferInstance, rigid, no_hp, no_sep⟩

/-- TBE-OP-8015 follows from the labelled interval quotient. -/
theorem op8015 : Curated100Frontier8015 :=
  ⟨X, inferInstance, beta, rigid, no_sep⟩

/-- TBE-OP-8102 follows from the labelled interval quotient. -/
theorem op8102 : Curated100Frontier8102 :=
  ⟨X, inferInstance, rigid, no_ct, no_dispersion⟩

/-- TBE-OP-8300 follows from the labelled interval quotient. -/
theorem op8300 : Curated100Frontier8300 :=
  ⟨X, inferInstance, coreCompactSpace_of_locallyCompactSpace, rigid, no_ct⟩

/-- TBE-OP-8776 follows from the labelled interval quotient. -/
theorem op8776 : Curated100Frontier8776 :=
  ⟨X, inferInstance, rigid, no_cn, no_sep⟩

/-- TBE-OP-8818 follows from the labelled interval quotient. -/
theorem op8818 : Curated100Frontier8818 :=
  ⟨X, inferInstance, beta, rigid, large.not_ge⟩

/-- TBE-OP-9227 follows from the labelled interval quotient. -/
theorem op9227 : Curated100Frontier9227 :=
  ⟨X, inferInstance, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _ (arc) _), beta, rigid⟩

/-- TBE-OP-9235 follows from the labelled interval quotient. -/
theorem op9235 : Curated100Frontier9235 :=
  ⟨X, inferInstance, beta, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (local_arc) _), rigid⟩

/-- TBE-OP-9274 follows from the labelled interval quotient. -/
theorem op9274 : Curated100Frontier9274 :=
  ⟨X, inferInstance, beta, rigid, no_dispersion⟩

/-- TBE-OP-9352 follows from the labelled interval quotient. -/
theorem op9352 : Curated100Frontier9352 :=
  ⟨X, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (local_arc) _), rigid, no_frechet⟩

/-- TBE-OP-9388 follows from the labelled interval quotient. -/
theorem op9388 : Curated100Frontier9388 :=
  ⟨X, inferInstance, beta, rigid, no_weight⟩

/-- TBE-OP-9605 follows from the labelled interval quotient. -/
theorem op9605 : Curated100Frontier9605 :=
  ⟨X, inferInstance, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _ (arc) _), rigid, no_ct⟩

/-- TBE-OP-9633 follows from the labelled interval quotient. -/
theorem op9633 : Curated100Frontier9633 :=
  ⟨X, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (local_arc) _), rigid, no_ct⟩

/-- TBE-OP-9675 follows from the labelled interval quotient. -/
theorem op9675 : Curated100Frontier9675 :=
  ⟨X, inferInstance, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _ (arc) _), rigid, no_frechet⟩

/-- TBE-OP-9698 follows from the labelled interval quotient. -/
theorem op9698 : Curated100Frontier9698 :=
  ⟨X, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (local_arc) _), rigid, no_radial⟩

/-- TBE-OP-9845 follows from the labelled interval quotient. -/
theorem op9845 : Curated100Frontier9845 :=
  ⟨X, inferInstance, beta, coreCompactSpace_of_locallyCompactSpace, rigid⟩

/-- TBE-OP-9898 follows from the labelled interval quotient. -/
theorem op9898 : Curated100Frontier9898 :=
  ⟨X, inferInstance, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _ (arc) _), rigid, no_sequential⟩

/-- TBE-OP-9911 follows from the labelled interval quotient. -/
theorem op9911 : Curated100Frontier9911 :=
  ⟨X, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (local_arc) _), rigid, no_sequential⟩

/-- TBE-OP-10005 follows from the labelled interval quotient. -/
theorem op10005 : Curated100Frontier10005 :=
  ⟨X, inferInstance, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _ (arc) _), rigid, no_radial⟩

/-- TBE-OP-10199 follows from the labelled interval quotient. -/
theorem op10199 : Curated100Frontier10199 :=
  ⟨X, inferInstance, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _ (arc) _), rigid, no_hp⟩

/-- TBE-OP-10260 follows from the labelled interval quotient. -/
theorem op10260 : Curated100Frontier10260 :=
  ⟨X, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (local_arc) _), rigid, no_hp⟩

/-- TBE-OP-10723 follows from the labelled interval quotient. -/
theorem op10723 : Curated100Frontier10723 :=
  ⟨X, inferInstance, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _ (arc) _), rigid, no_cn⟩

/-- TBE-OP-10784 follows from the labelled interval quotient. -/
theorem op10784 : Curated100Frontier10784 :=
  ⟨X, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (local_arc) _), rigid, no_cn⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6663
