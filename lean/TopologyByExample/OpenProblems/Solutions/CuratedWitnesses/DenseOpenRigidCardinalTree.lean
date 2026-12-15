/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.RigidTreeProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.SmallClasses

/-!
# Witnesses from the rigid cardinal tree with its dense open topology

Retopologise the rigid labelled tree so that its open sets are the dense open sets together with
the empty set. The resulting space is rigid, hyperconnected, $T_1$, anticompact and sequentially
discrete, but it is neither Lindelöf nor sober and its weight exceeds `𝔠`.

A hyperconnected space is strongly connected and preconnected. A sequentially discrete space is
totally path disconnected; since the space is not Lindelöf it has more than one point, so it is
not path connected, and therefore (being preconnected) not locally path connected. A rigid
homogeneous space has at most one point, so the space is not homogeneous. An anticompact space is
well filtered and a $T_1$ space is a d-space.

These facts settle TBE-OP-8997, 9801, 9804, 10050, 10113, 10347, 10472, 10857 and 10892 in ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.DenseOpenRigidCardinalTree

open FrontierMined TopologyByExample.Spaces

/-- The rigid cardinal tree with its dense open topology, as a carrier for the witnesses below. -/
abbrev X : Type := DenseTree.Y

private theorem not_subsingleton : ¬Subsingleton X := fun _ =>
  DenseTree.not_lindelofSpace inferInstance

private theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace X := fun _ =>
  not_subsingleton TotallyPathDisconnectedSpace.subsingleton

private theorem not_homogeneousSpace : ¬HomogeneousSpace X := fun _ =>
  not_subsingleton PolishSpaces.homogeneous_rigid_subsingleton

/-- TBE-OP-10050: a rigid strongly connected space that is not path connected. -/
theorem op10050 : Curated100Frontier10050 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_pathPreconnectedSpace⟩

/-- TBE-OP-10113: a rigid well-filtered space that is not sober. -/
theorem op10113 : Curated100Frontier10113 :=
  ⟨X, inferInstance, inferInstance, anticompact_wellFilteredSpace, DenseTree.not_soberSpace⟩

/-- TBE-OP-10347: a sequentially discrete strongly connected space of weight greater than `𝔠`. -/
theorem op10347 : Curated100Frontier10347 :=
  ⟨X, inferInstance, inferInstance, inferInstance, DenseTree.not_weightAtMostContinuum⟩

/-- TBE-OP-10472: a hyperconnected sequentially discrete space that is not homogeneous. -/
theorem op10472 : Curated100Frontier10472 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_homogeneousSpace⟩

/-- TBE-OP-10857: a hyperconnected rigid space that is not locally path connected. -/
theorem op10857 : Curated100Frontier10857 :=
  ⟨X, inferInstance, inferInstance, inferInstance, fun _ =>
    not_pathPreconnectedSpace pathPreconnectedSpace_of_locallyPathConnectedSpace⟩

/-- TBE-OP-10892: a hyperconnected totally path disconnected space that is not homogeneous. -/
theorem op10892 : Curated100Frontier10892 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_homogeneousSpace⟩

/-- TBE-OP-8997: a rigid d-space that is not sober. -/
theorem op8997 : Curated100Frontier8997 :=
  ⟨X, inferInstance, dSpace_of_t1Space, inferInstance, DenseTree.not_soberSpace⟩

/-- TBE-OP-9801: a hyperconnected rigid space that is not path connected. -/
theorem op9801 : Curated100Frontier9801 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_pathPreconnectedSpace⟩

/-- TBE-OP-9804: a strongly connected totally path disconnected space of weight greater
than `𝔠`. -/
theorem op9804 : Curated100Frontier9804 :=
  ⟨X, inferInstance, inferInstance, inferInstance, DenseTree.not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.DenseOpenRigidCardinalTree
