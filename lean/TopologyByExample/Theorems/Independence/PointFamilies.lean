/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactProbePytkeev
public import TopologyByExample.Theorems.DeltaPytkeevProperty

/-!
# The Pytkeev property in subspaces of countably tight compacta

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

variable {X : Type*} [TopologicalSpace X]

/-- Every subspace of a countably tight compact Hausdorff space has
the Pytkeev property. -/
theorem pytkeev_compact_subtype [CompactSpace X] [T2Space X] [CountablyTightSpace X]
    (S : Set X) : PytkeevSpace S :=
  have h : PytkeevSpace X := PytkeevSpace.of_compactlyGenerated
  h.of_embedding IsEmbedding.subtypeVal

end TopologyByExample.Independence
