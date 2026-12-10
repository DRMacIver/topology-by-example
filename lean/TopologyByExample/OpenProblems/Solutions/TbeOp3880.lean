/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.EgUniformBase.Basic

/-!
# A metacompact nonparacompact Eberlein–Grothendieck space

The Arhangel'skii survey in Pearl (ed.), *Problems from Topology Proceedings* (Topology Atlas,
2003), From §4.4, p. 129, asks: "Are there metacompact nonparacompact EG-spaces?" The answer
is yes. The space of left vertices, right vertices and edges of
`TopologyByExample.OpenProblems.Solutions.EgUniformBase` embeds in `C_p(K)` for the one-point
compactification `K` of a discrete space, is metacompact, and is a Hausdorff space that is not
normal, hence not paracompact. No published source recording this answer was found.

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. Not claimed as new. Not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3880

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.EgUniformBase

/-- There is a metacompact nonparacompact Eberlein–Grothendieck space. -/
theorem proved : PearlTopologyProceedings2.ArhangelskiiS44MetacompactNonparacompactEgSpace :=
  ⟨Pt, inferInstance, isEgSpace, metacompactSpace, not_paracompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3880
