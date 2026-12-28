/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingMorePathComponents
public import TopologyByExample.Theorems.ArtinianHomotopy

/-!
# Contractible path components in escaping extensions

Contractibility of each path component passes from the original space
to the extension. This controls the fundamental and higher homotopy groups.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Topology LocalHomotopy

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem contractible_parts (h : ∀ x : X, ContractibleSpace (pathComponent x))
    (p : M.Space) : ContractibleSpace (pathComponent p) := by
  by_cases hp : p ∈ range Space.old
  · obtain ⟨x, rfl⟩ := hp
    rw [(M.components x).2]
    have := h x
    exact (M.embedding.isEmbedding.homeomorphImage _).symm.contractibleSpace
  rw [(M.outsider hp).2]
  infer_instance

theorem homotopy (h : ∀ x : X, ContractibleSpace (pathComponent x)) :
    AsphericalSpace M.Space ∧ FiniteFundamentalGroupSpace M.Space ∧
    TorsionFreeFundamentalGroupSpace M.Space := by
  have hw (p : M.Space) : WeakContractible (pathComponent p) := by
    have := M.contractible_parts h p
    exact weakContractible_of_contractible
  exact ⟨aspherical_of_weak_components hw, finiteFundamentalGroup_of_weak_components hw,
    torsionFreeFundamentalGroup_of_weak_components hw⟩

end TopologyByExample.EscapingTraces.Data
