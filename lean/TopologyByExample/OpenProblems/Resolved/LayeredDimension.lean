/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Spaces.LayeredDimension
import TopologyByExample.Spaces.LeafBundle011

/-!
# A weakly infinite-dimensional D-space failing countable metacompactness

The marked Balogh space supplies all three signs in TBE-OP-11400.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved

/-- The marked Balogh space realises the triple in TBE-OP-11400. -/
public theorem markedBaloghTriple : FrontierMined.RankedTriple0618 :=
  ⟨MarkedBalogh.Space, inferInstance, MarkedBalogh.not_countablyMetacompact,
    MarkedBalogh.vanDouwen, MarkedBalogh.weaklyInfiniteDimensional⟩

end TopologyByExample.OpenProblems.Resolved
