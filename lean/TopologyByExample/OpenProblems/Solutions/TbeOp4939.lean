/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.Spaces.NovakCofiniteExtension

/-!
# Solution wrapper for `TbeOp4939`

The space construction and property proofs live in
`TopologyByExample.Spaces.NovakCofiniteExtension`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4939

open TopologyByExample.Spaces.NovakCofiniteExtension in
/-- Binary products do not preserve countable metacompactness. -/
theorem disproved : ¬ FrontierMined.TransferProductCountablyMetacompact :=
  fun h ↦ not_countablyMetacompactSpace_square (h Space Space inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp4939
