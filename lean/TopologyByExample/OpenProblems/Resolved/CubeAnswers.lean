/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.Spaces.SmallCover.CubeManifold
import TopologyByExample.Theorems.CWLefschetz

/-!
# A rationally acyclic small cover in the compact CW questions

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster. The construction was moved to the library by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.CubeManifold

open TopologyByExample.CubeManifold CWComplexes

/-- A nontrivial rationally acyclic homogeneous aspherical finite complex exists. -/
theorem op11645 : FrontierMined.CWObstructionRowMUA11645 := by
  have := small_connected
  exact ⟨Small, inferInstance, small_cw, inferInstance, inferInstance, small_aspherical,
    small_rational, small_nontrivial, small_homogeneous⟩

/-- A homogeneous finite complex with infinite fundamental group can have the fixed point
property. -/
theorem op11637 : FrontierMined.CWObstructionRowMUA11637 := by
  have := small_connected
  have := small_cw
  have := small_rational
  have hf : FixedPointProperty Small := cw_compact_rationallyAcyclic_fixedPointProperty
  refine ⟨Small, inferInstance, small_cw, inferInstance, inferInstance, small_infinite,
    small_homogeneous, ?_⟩
  exact ⟨fun h ↦ hf.out h h.continuous⟩

end TopologyByExample.OpenProblems.Resolved.CubeManifold
