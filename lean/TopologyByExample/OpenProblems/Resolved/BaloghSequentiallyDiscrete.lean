/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.Spaces.BaloghValues
import TopologyByExample.Theorems.SmallClasses

/-!
# A sequentially discrete Dowker space

Balogh's Dowker space is completely normal and is not countably metacompact. Its compact subsets
are finite, so a convergent sequence in it is eventually constant.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.BaloghSequentiallyDiscrete

/-- TBE-OP-9947. Balogh's Dowker space is completely normal and sequentially discrete, and it is
not countably metacompact. -/
theorem frontier9947 : FrontierMined.Curated100Frontier9947 :=
  have := Balogh.anticompactSpace
  ⟨Balogh.Space, inferInstance, inferInstance, AnticompactSpace.sequentiallyDiscreteSpace,
    Balogh.not_countablyMetacompactSpace⟩

end TopologyByExample.OpenProblems.Resolved.BaloghSequentiallyDiscrete
