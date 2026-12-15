/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Spaces.MarkedBalogh

/-!
# A realcompact completely normal Dowker space

The marked Balogh space has a continuous countable-to-one map to Cantor space,
which gives hereditary realcompactness. Its initial segments of levels obstruct
countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.RealcompactDowkerExample

open FrontierMined

/-- The space is completely normal. -/
theorem op10012 : Curated100Frontier10012 :=
  (by
    have := MarkedBalogh.hereditaryRealcompact
    exact ⟨MarkedBalogh.Space, inferInstance, inferInstance, realcompact_of_hereditary,
      MarkedBalogh.not_countablyMetacompact⟩)

/-- In particular, the space is normal. -/
theorem op10383 : Curated100Frontier10383 :=
  (by
    have := MarkedBalogh.hereditaryRealcompact
    exact ⟨MarkedBalogh.Space, inferInstance, inferInstance, realcompact_of_hereditary,
      MarkedBalogh.not_countablyMetacompact⟩)

end TopologyByExample.OpenProblems.Solutions.RealcompactDowkerExample
