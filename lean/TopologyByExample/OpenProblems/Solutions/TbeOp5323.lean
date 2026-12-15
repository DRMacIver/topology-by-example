/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep29E2Sums
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Spaces.ContinuumCube

/-!
# TBE-OP-5323: a disconnected space realising an open row, as a sum of three spaces

We prove that there is a space that is $T_0$, normal, not completely normal, not connected, locally
path connected, not first countable, not separable, σ-compact, not weakly locally compact. The
witness is the sum of the countable bouquet of circles `CountableBouquet`, the compact uncountable
star `CompactUncountableStar` and the continuum cube `ContinuumCube` $= [0, 1]^{[0, 1]}$. Each of
them is $T_0$, normal, locally path connected and σ-compact, and a finite sum has each of these
properties when every summand has it. Each forbidden property fails for some summand, and so for the
sum, since each of these properties passes from a sum to its summands: the continuum cube is not
completely normal, the countable bouquet of circles is neither first countable nor weakly locally
compact and the compact uncountable star is not separable. A sum of two nonempty spaces is not
connected. A short argument from properties proved in the library; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5323

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5323 holds: the sum of the countable bouquet of circles, the compact uncountable star and
the continuum cube realises the row. -/
theorem proved :
    OtherPropertiesRowMUA9x209T0AndNormalAndNotCompletelyNormalAndNotConnecteH25B84B := by
  have := CountableBouquet.locallyInjectivelyPathConnectedSpace
  have := CountableBouquet.not_firstCountableTopology
  have : ¬WeaklyLocallyCompactSpace CountableBouquet := fun _ ↦
    CountableBouquet.not_firstCountableTopology
      firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have := CompactUncountableStar.completelyNormalSpace
  have := CompactHausdorff.compactUncountableStar_not_firstCountable
  have : ¬TopologicalSpace.SeparableSpace CompactUncountableStar := fun _ ↦
    CompactHausdorff.compactUncountableStar_not_ccc countableChainCondition_of_separableSpace
  have := ContinuumCube.locallyInjectivelyPathConnectedSpace
  have := ContinuumCube.not_completelyNormalSpace
  have := ContinuumCube.separableSpace
  refine ⟨CountableBouquet ⊕ (CompactUncountableStar ⊕ ContinuumCube), inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5323
