/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeOneTests
public import TopologyByExample.Theorems.NodecCompact

/-!
# Selection at infinity for nodec spaces

Use compactness of countably compact nodec spaces on closed subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- The countable compactness criterion in a nodec space. -/
theorem onePoint_nodec [CountablyParacompactSpace X] (hd : NodecSpace X) :
    (FrechetUrysohnSpace X → FrechetUrysohnSpace (OnePoint X)) ∧
      (PointwiseCountableType X → Space .four (OnePoint X) → WeaklyLocallyCompactSpace X) := by
  apply onePoint_cover_test (.inl inferInstance)
  intro F _ hf
  have := isCountablyCompact_iff_countablyCompactSpace.mp hf
  exact isCompact_iff_compactSpace.mpr (hd.of_isEmbedding IsEmbedding.subtypeVal).compact

end TopologyByExample.Alpha
