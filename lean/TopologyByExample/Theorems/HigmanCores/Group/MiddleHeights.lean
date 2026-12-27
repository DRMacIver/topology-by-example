/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Group.Heights

/-!
# Upper-height equations at vertices 120 through 239

All contraction diagrams use the same ambient table of heights.
We check this range of principal upper sets independently.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores.EdgeLabels

open MapSearch

set_option maxRecDepth 6000 in
-- Evaluate 120 upper-set sums in the kernel.
/-- Each vertex numbered 120 through 239 satisfies the upper-height equation. -/
theorem middle_columns :
    natAll (fun j ↦ decide (column (j + 120) = 1)) 120 = true := by
  decide +kernel

end TopologyByExample.FinitePoset.HigmanCores.EdgeLabels
