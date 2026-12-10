/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.EgUniformBase.Basic

/-!
# A non-metrizable Eberlein–Grothendieck space with a uniform base

The Arhangel'skii survey in Pearl (ed.), *Problems from Topology Proceedings* (Topology Atlas,
2003), From §4.4, p. 129, asks: "Is every EG-space having a uniform basis metrizable?" The
answer is no. The space of left vertices, right vertices and edges of
`TopologyByExample.OpenProblems.Solutions.EgUniformBase` embeds in `C_p(K)` for the one-point
compactification `K` of a discrete space and has a uniform base, but it is not normal, hence not
metrizable. No published source recording this answer was found.

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. Not claimed as new. Not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3879

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.EgUniformBase

/-- Not every Eberlein–Grothendieck space with a uniform base is metrizable. -/
theorem disproved : ¬ PearlTopologyProceedings2.ArhangelskiiS44EgSpaceUniformBaseMetrizable :=
  fun h => not_metrizableSpace (h Pt isEgSpace hasUniformBase)

end TopologyByExample.OpenProblems.Solutions.TbeOp3879
