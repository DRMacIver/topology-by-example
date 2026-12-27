/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EmptyConnectedLocus
public import TopologyByExample.Theorems.ThinPlaneSets
import Mathlib.Analysis.Complex.Basic

/-!
# Plane embeddings of compact spaces with no locally connected open part

Local connectedness of the plane forces these embeddings to
have empty interior. Small covers of order two then suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- An intrinsic criterion for the covering dimension of a
compact space with a plane embedding. -/
theorem dimAtMostOneSpace_of_embedding_of_empty_connected_locus {X : Type*}
    [TopologicalSpace X] [CompactSpace X] {f : X → ℂ} (hf : IsEmbedding f)
    (he : openLocallyConnectedLocus X = ∅) : DimAtMostOneSpace X :=
  (Homeomorph.dimAtMostOneSpace_iff hf.toHomeomorph).mpr
    (dimAtMostOneSpace_of_isCompact_emptyInterior (isCompact_range hf.continuous)
      (interior_range_eq_empty_of_openLocallyConnectedLocus hf he))

end TopologyByExample
