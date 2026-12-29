/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchingFenceNetworks
public import TopologyByExample.Theorems.CountableCompactType
public import TopologyByExample.Spaces.FenceSeparation
public import TopologyByExample.Spaces.FenceTransfers
public import TopologyByExample.Spaces.LuzinColumns
import TopologyByExample.Operators.DenseSetProducts
import TopologyByExample.Theorems.ArtinianProductClosed
import TopologyByExample.Theorems.DiscreteCoversCompactSets
import TopologyByExample.Theorems.DiscreteCoversNetwork
import TopologyByExample.Theorems.DiscreteCoversProd
import TopologyByExample.Theorems.SequenceKNetworks

/-!
# Two σ-discrete spaces with unseparated closed discrete sets

The branching fence keeps countable closed sets on its rim even though
the whole space is a countable union of discrete subspaces. Using the
Ψ-space on the rim gives a space of countable type. Using columns
instead gives one with a σ-locally finite k-network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.BranchingFence

open FenceApex.Point

variable {X : Type*} [TopologicalSpace X]

/-- Branching fences over a space, with an apex attached at the first edges. -/
abbrev Over (X : Type*) [TopologicalSpace X] := FenceApex.Over X base

instance [Nonempty X] : Nontrivial (Over X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨apex, old (x, tip), by simp⟩

theorem closed_rim :
    IsClosedEmbedding (fun x : X ↦ (old (x, tip) : Over X)) :=
  FenceApex.isClosedEmbedding_rim isClosed_tip

theorem not_collectionwiseHausdorff (h : ¬ CollectionwiseHausdorffSpace X) :
    ¬ CollectionwiseHausdorffSpace (Over X) := by
  intro h'
  exact h (CollectionwiseHausdorffSpace.of_closedEmbedding closed_rim)

theorem pseudonormal [Nonempty X] [PseudonormalSpace X] [ZeroDimensionalSpace X] :
    PseudonormalSpace (Over X) :=
  FenceApex.pseudonormal_over isClosed_tip only_tip (fun _ ↦ shrink)
    (isOpen_tail 1) trivial (Nat.not_succ_le_zero _)

theorem denseIsolatedPoints (h : DenseIsolatedPoints X) :
    DenseIsolatedPoints (Over X) := by
  apply FenceApex.denseIsolatedPoints
  apply DenseIsolatedPoints.prod h
  apply dense_edges.mono
  rintro _ ⟨n, rfl⟩
  exact isOpen_edge n

theorem sigmaDiscrete_over [SigmaClosedDiscreteSpace X] : SigmaDiscreteSpace (Over X) := by
  have : SigmaDiscreteSpace X := SigmaClosedDiscreteSpace.sigmaDiscrete
  have : SigmaDiscreteSpace (X × Space) := SigmaDiscreteSpace.prod
  infer_instance

theorem compactSetsCountable_over [SigmaClosedDiscreteSpace X] :
    CompactSetsCountable (Over X) :=
  FenceApex.compactSetsCountable
    (CompactSetsCountable.of_sigmaClosedDiscrete.prod compactSetsCountable)

theorem kNetwork_over [SigmaClosedDiscreteSpace X] [AnticompactSpace X] :
    SigmaLocallyFiniteKNetwork (Over X) := by
  have : SigmaLocallyFiniteNetwork X := SigmaClosedDiscreteSpace.network
  have : SigmaLocallyFiniteKNetwork X := SigmaLocallyFiniteKNetwork.of_anticompact
  have : SigmaLocallyFiniteKNetwork (X × Space) := SigmaLocallyFiniteKNetwork.product
  infer_instance

end TopologyByExample.BranchingFence

namespace TopologyByExample.LuzinBranches

/-- A branching fence over the Ψ-space of a Luzin family. -/
abbrev Space := BranchingFence.Over LuzinTraces.Space

theorem not_collectionwiseHausdorff : ¬ CollectionwiseHausdorffSpace Space :=
  BranchingFence.not_collectionwiseHausdorff LuzinTraces.exampleFamily.not_collectionwiseHausdorff

theorem pseudonormal : PseudonormalSpace Space := by
  have : PseudonormalSpace LuzinTraces.Space := LuzinTraces.exampleFamily.pseudonormal
  have : ZeroDimensionalSpace LuzinTraces.Space :=
    LuzinTraces.exampleFamily.data.zeroDimensionalSpace
  exact BranchingFence.pseudonormal

theorem sigmaDiscrete : SigmaDiscreteSpace Space := by
  have : SigmaClosedDiscreteSpace LuzinTraces.Space := PsiSpace.sigmaClosedDiscrete
  exact BranchingFence.sigmaDiscrete_over

theorem compactSetsCountable : CompactSetsCountable Space := by
  have : SigmaClosedDiscreteSpace LuzinTraces.Space := PsiSpace.sigmaClosedDiscrete
  exact BranchingFence.compactSetsCountable_over

theorem countableType : CountableTypeSpace Space :=
  compactSetsCountable.countableType

theorem separable : SeparableSpace Space := by
  have : SeparableSpace LuzinTraces.Space := LuzinTraces.exampleFamily.data.separableSpace
  infer_instance

theorem denseIsolatedPoints : DenseIsolatedPoints Space :=
  BranchingFence.denseIsolatedPoints
    (LuzinTraces.exampleFamily.data.dense.mono (fun x ↦ LuzinTraces.exampleFamily.data.isolated x))

end TopologyByExample.LuzinBranches

namespace TopologyByExample.ColumnBranches

/-- A branching fence over the column modification of the Ψ-space. -/
abbrev Space := BranchingFence.Over LuzinColumns.Space

theorem not_collectionwiseHausdorff : ¬ CollectionwiseHausdorffSpace Space :=
  BranchingFence.not_collectionwiseHausdorff LuzinColumns.not_collectionwiseHausdorff

theorem pseudonormal : PseudonormalSpace Space :=
  BranchingFence.pseudonormal

theorem sigmaDiscrete : SigmaDiscreteSpace Space :=
  BranchingFence.sigmaDiscrete_over

theorem compactSetsCountable : CompactSetsCountable Space :=
  BranchingFence.compactSetsCountable_over

theorem sigmaLocallyFiniteKNetwork : SigmaLocallyFiniteKNetwork Space :=
  BranchingFence.kNetwork_over

theorem denseIsolatedPoints : DenseIsolatedPoints Space := by
  apply BranchingFence.denseIsolatedPoints
  apply LuzinColumns.dense_ground.mono
  rintro (⟨n, k⟩ | i) hx
  · exact LuzinColumns.isOpen_dot n k
  exact (hx ⟨i, rfl⟩).elim

end TopologyByExample.ColumnBranches
