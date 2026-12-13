/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.Spaces.SolomonVariant

/-!
# TBE-OP-5753: Solomon space with repeated isolated levels is not countably compact

`IsolatedLevels.proj SolomonVariant.reservoir` is a continuous surjection from
`SolomonVariant.Space` onto `SolomonScattered`. If `SolomonVariant.Space` were countably compact,
then `SolomonScattered` would be countably compact and hence countably metacompact, contradicting
`SolomonScattered.not_countablyMetacompactSpace`. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5753

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5753: `SolomonVariant.Space` is not countably compact. -/
theorem disproved :
    ¬ FrontierMined.PartialMatchSolomonRepeatedIsolatedLevelsHasCountablyCompact := by
  intro h
  have : CountablyCompactSpace SolomonVariant.Space := h
  have hsurj : Function.Surjective (IsolatedLevels.proj SolomonVariant.reservoir) :=
    fun x ↦ ⟨IsolatedLevels.sample SolomonVariant.reservoir x 0,
      IsolatedLevels.proj_sample SolomonVariant.reservoir x 0⟩
  have hcc : CountablyCompactSpace SolomonScattered := by
    refine ⟨?_⟩
    rw [← hsurj.range_eq, ← image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image
      (IsolatedLevels.continuous_proj SolomonVariant.reservoir)
  exact SolomonScattered.not_countablyMetacompactSpace inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5753
