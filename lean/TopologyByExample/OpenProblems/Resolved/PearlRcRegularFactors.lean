/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# RC-regularity of factors

The issue 46 report calls attention to the absence of a density condition. The product
embedding restricts to each slice, giving embeddings into the very same R-closed space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Topology

namespace TopologyByExample.OpenProblems.Resolved.PearlRcRegularFactors

/-- TBE-OP-3707. Each factor embeds as a slice since the other factor is nonempty. -/
public theorem proved :
    PearlTopologyProceedings1.PearlC64ProductRcRegularImpliesFactorsRcRegular := by
  rintro X Y _ _ ⟨x⟩ ⟨y⟩ hX tX hY tY ⟨_, _, Z, t, e, hZ, he⟩
  exact ⟨⟨hX, tX, Z, t, _, hZ, he.comp (isEmbedding_prodMkLeft y)⟩,
    ⟨hY, tY, Z, t, _, hZ, he.comp (isEmbedding_prodMkRight x)⟩⟩

end TopologyByExample.OpenProblems.Resolved.PearlRcRegularFactors
