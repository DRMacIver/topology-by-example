/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions
public import TopologyByExample.Spaces.HewittStarIndiscreteLoop

/-!
# TBE-OP-5624: Hewitt star indiscrete loop is not sequentially compact

`HewittStarIndiscreteLoop.proj` maps continuously and surjectively onto
`HewittStarIndiscreteLoop.BaseSpace`, which is a `HewittBaseCondensation.Condensed` space and
therefore not countably compact (having an infinite closed discrete set with one ordinary point
per real-indexed corkscrew copy). Hence `HewittStarIndiscreteLoop` is not countably compact and
thus not sequentially compact. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5624

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

/-- TBE-OP-5624: `HewittStarIndiscreteLoop` is not sequentially compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchHewittStarIndiscreteLoopHasSequentiallyCompact := by
  intro h
  have : SeqCompactSpace HewittStarIndiscreteLoop := h
  have : CountablyCompactSpace HewittStarIndiscreteLoop.BaseSpace := by
    refine ⟨?_⟩
    rw [← HewittStarIndiscreteLoop.proj_surjective.range_eq, ← Set.image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image
      HewittStarIndiscreteLoop.continuous_proj
  exact hewittBaseCondensation_not_countablyCompactSpace _ this

end TopologyByExample.OpenProblems.Solutions.TbeOp5624
