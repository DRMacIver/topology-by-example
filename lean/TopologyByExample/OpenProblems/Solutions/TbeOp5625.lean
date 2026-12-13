/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions
public import TopologyByExample.Spaces.HewittStarIndiscreteTail

/-!
# TBE-OP-5625: Hewitt star indiscrete tail is not sequentially compact

`HewittStarIndiscreteTail.proj` maps continuously and surjectively onto
`HewittStarIndiscreteTail.BaseSpace`, which is a `HewittBaseCondensation.Condensed` space and
therefore not countably compact. Hence `HewittStarIndiscreteTail` is not countably compact and thus
not sequentially compact. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5625

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

/-- TBE-OP-5625: `HewittStarIndiscreteTail` is not sequentially compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchHewittStarIndiscreteTailHasSequentiallyCompact := by
  intro h
  have : SeqCompactSpace HewittStarIndiscreteTail := h
  have : CountablyCompactSpace HewittStarIndiscreteTail.BaseSpace := by
    refine ⟨?_⟩
    rw [← HewittStarIndiscreteTail.proj_surjective.range_eq, ← Set.image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image
      HewittStarIndiscreteTail.continuous_proj
  exact hewittBaseCondensation_not_countablyCompactSpace _ this

end TopologyByExample.OpenProblems.Solutions.TbeOp5625
