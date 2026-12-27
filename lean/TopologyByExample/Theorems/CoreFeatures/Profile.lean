/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.NetworkPairs
public import TopologyByExample.Theorems.SigmaCompactGroupable
public import TopologyByExample.Theorems.GroupableClosedSubspaces
public import TopologyByExample.Spaces.LeafBundle027
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace

/-!
# Four properties with strengthened positive witnesses

The positive instances of the groupable ω-subcover property come with
σ-compactness, and the positive instances of k-Lindelöfness come with
countable k-networks. These stronger witnesses simplify the treatment
of sums and labelling.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreFeatures

open SelectionPrinciples CoverGames

/-- Four specified signs with concrete witnesses for the positive cover properties. -/
structure Profile (X : Type*) [TopologicalSpace X] (d k g l : Bool) : Prop where
  /-- Countable dimension. -/
  dimension : CountableDimensionalSpace X ↔ d = true
  /-- Detection of open sets by compact subspaces. -/
  coherent : CompactlyCoherentSpace X ↔ k = true
  /-- σ-compactness in the positive groupable case. -/
  sigma : g = true → SigmaCompactSpace X
  /-- Failure of groupable ω-subcovers in the negative case. -/
  groupable : OmegaChooseGroupable X → g = true
  /-- Countable k-network in the positive k-Lindelöf case. -/
  network : l = true → CountableKNetwork X
  /-- Failure of k-Lindelöfness in the negative case. -/
  lindelof : CountableSubcover .compact X → l = true

namespace Profile

variable {X : Type*} [TopologicalSpace X] {d k g l : Bool}

/-- The third sign is exactly the groupable ω-subcover property. -/
theorem groupable_iff (h : Profile X d k g l) : OmegaChooseGroupable X ↔ g = true :=
  ⟨h.groupable, fun hg ↦ by
    have := h.sigma hg
    exact OmegaChooseGroupable.of_sigmaCompact⟩

/-- The fourth sign is exactly k-Lindelöfness. -/
theorem lindelof_iff (h : Profile X d k g l) : CountableSubcover .compact X ↔ l = true :=
  ⟨h.lindelof, fun hl ↦ by
    have := h.network hl
    exact NetworkPairs.kLindelof⟩

end Profile

/-- There is a nonempty separable Hausdorff space with the four prescribed signs. -/
def Model (d k g l : Bool) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Nonempty X ∧ T2Space X ∧ SeparableSpace X ∧ Profile X d k g l

end TopologyByExample.CoreFeatures
