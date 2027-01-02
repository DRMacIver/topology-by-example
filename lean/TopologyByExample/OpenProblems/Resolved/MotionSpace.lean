/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.AlmostDisjointMotion.SmallTopology

/-!
# A countable space whose homeomorphism group is infinite and locally finite

Under the continuum hypothesis the small topology of a rigid almost disjoint system answers two
questions. The module `Spaces.AlmostDisjointMotion.SmallTopology` constructs the space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.

Reorganised as a thin adapter to the library by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Motion

open TopologyByExample.AlmostDisjointMotion

/-- **TBE-OP-11501.** Under the Continuum Hypothesis there is a strongly locally homogeneous `T₀`
space with a countably infinite homeomorphism group. -/
public theorem op11501 : continuum.{0} = aleph 1 →
    FrontierMined.HomeomorphismObstructionRowMUA11501 := fun hCH ↦ by
  obtain ⟨X, t, h1, h2, h3, -, -, h4⟩ := exists_space_of_continuum hCH
  exact ⟨X, t, h1, h2, h3, h4⟩

/-- **TBE-OP-11646.** Under the Continuum Hypothesis there is a strongly locally homogeneous `T₀`
space whose homeomorphism group is infinite, has only elements of finite order and is a topological
group in the compact-open topology. -/
public theorem op11646 : continuum.{0} = aleph 1 →
    FrontierMined.HomeomorphismObstructionRowMUA11646 := fun hCH ↦ by
  obtain ⟨X, t, h1, h2, -, h3, h4, h5⟩ := exists_space_of_continuum hCH
  exact ⟨X, t, h1, h2, h3, h4, h5⟩

end TopologyByExample.OpenProblems.Resolved.Motion
