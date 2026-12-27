/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Group.Heights

/-!
# Upper-height equations at vertices 240 through 337

All contraction diagrams use the same ambient table of heights.
We check this range of principal upper sets independently.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores.EdgeLabels

open MapSearch

set_option maxRecDepth 6000 in
-- Evaluate 98 upper-set sums in the kernel.
/-- Each vertex numbered 240 through 337 satisfies the upper-height equation. -/
theorem high_columns :
    natAll (fun j ↦ decide (column (j + 240) = 1)) 98 = true := by
  decide +kernel

end TopologyByExample.FinitePoset.HigmanCores.EdgeLabels
