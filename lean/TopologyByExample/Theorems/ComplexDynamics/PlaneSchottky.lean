/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import MLC.NearTools
import MLC.SchottkyProof
import MLC.UzD

/-!
# A normality criterion for the twice-punctured plane

The estimate for holomorphic maps omitting two given values follows
from the universal covering of the twice-punctured plane. Only the
estimate is needed both in the dynamical plane and in parameter space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample

/-- Schottky's estimate for the twice-punctured plane on compact subdiscs,
in the normalisation of the near-parabolic estimates. -/
theorem plane_schottky : MLC.Near.Schottky := MLC.Near.schottky MLC.Uz.planeUnif

end TopologyByExample
