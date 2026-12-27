/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.Spaces.SmallCover.OddCube

/-!
# Fixed points on the small cover of the join of two pentagons

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster. The construction was moved to the library by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.OddCube

open TopologyByExample.OddCube

/-- On a homogeneous finite complex every homeomorphism can have a fixed point although some
continuous self-map has none. -/
theorem op11639 : FrontierMined.CWObstructionRowMUA11639 := by
  have := odd_connected
  have := odd_cw
  refine ⟨Odd, inferInstance, odd_cw, inferInstance, inferInstance, fun h ↦ ?_,
    odd_homogeneous, homeomorph_fixed homology_one homology_two homology_high⟩
  obtain ⟨p, hp⟩ := h.out move move_continuous
  exact move_ne p hp

end TopologyByExample.OpenProblems.Resolved.OddCube
