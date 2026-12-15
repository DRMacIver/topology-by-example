/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.Spaces.IntervalFan

/-!
# A Dowker space with the fixed-point property

The interval fan over the marked Balogh space is normal and has the fixed-point property.
Its closed base rules out countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.FixedPointDowker

open FrontierMined

/-- The marked Balogh space is totally path disconnected. -/
theorem op9634 : Curated100Frontier9634 :=
  (by
    exact ⟨IntervalFan MarkedBalogh.Space, inferInstance, IntervalFan.fixedPointProperty,
      IntervalFan.normal, fun h ↦ MarkedBalogh.not_countablyMetacompact
        IntervalFan.base_countablyMetacompact⟩)

end TopologyByExample.OpenProblems.Solutions.FixedPointDowker
