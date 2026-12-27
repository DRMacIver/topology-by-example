/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Coherence
public import TopologyByExample.Theorems.CoreCube.Covers
public import TopologyByExample.Theorems.CoreCube.Network
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.Subspaces.Selection
public import TopologyByExample.Theorems.GroupableClosedSubspaces
public import TopologyByExample.Theorems.SigmaCompactGroupable
public import TopologyByExample.Theorems.NetworkPairs

/-!
# Four independent properties supplied by the second attachment

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

open CoverGames SelectionPrinciples

theorem dimension_iff [CountableDimensionalSpace A.B] [CountableDimensionalSpace S] :
    CountableDimensionalSpace (Space A S T) ↔ CountableDimensionalSpace T :=
  ⟨fun _ ↦ PolishSpaces.countableDimensionalSpace_of_isEmbedding
    (closed_right (A := A) (S := S) (T := T)).isEmbedding,
    fun _ ↦ dimension⟩

theorem coherent_iff [FirstCountableTopology A.B] [CompactlyCoherentSpace S] :
    CompactlyCoherentSpace (Space A S T) ↔ CompactlyCoherentSpace T :=
  ⟨fun _ ↦ coherent_closed (closed_right (A := A) (S := S) (T := T)), fun _ ↦ coherent⟩

theorem groupable_iff [SigmaCompactSpace A.B] [SigmaCompactSpace S]
    (h : OmegaChooseGroupable T → SigmaCompactSpace T) :
    OmegaChooseGroupable (Space A S T) ↔ OmegaChooseGroupable T := by
  refine ⟨fun hg ↦ hg.of_isClosedEmbedding (closed_right (A := A) (S := S) (T := T)), fun hg ↦ ?_⟩
  have := h hg
  have : SigmaCompactSpace (Space A S T) := sigma
  exact OmegaChooseGroupable.of_sigmaCompact

theorem k_lindelof_iff [SecondCountableTopology A.B] [SecondCountableTopology S]
    (h : CountableSubcover .compact T → CountableKNetwork T) :
    CountableSubcover .compact (Space A S T) ↔ CountableSubcover .compact T := by
  refine ⟨CountableSubcover.of_closedEmbedding (closed_right (A := A) (S := S) (T := T)),
    fun hl ↦ ?_⟩
  have := h hl
  have : CountableKNetwork S := CountableKNetwork.of_secondCountable
  have : CountableKNetwork (Space A S T) := network
  exact NetworkPairs.kLindelof

end Space

end TopologyByExample.CoreCube
