/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Solutions.TbeOp3236

/-!
# Compact `G_δ` subsets of Tychonoff paratopological groups are dyadic (A–T 10.3.4)

Problem TBE-OP-2358 (A. V. Arhangel'skii and M. G. Tkachenko, *Topological Groups and Related
Structures*, 2008, Open Problem 10.3.4, dyadic part, Tychonoff case) asks whether every nonempty
compact `G_δ` subset of a Tychonoff paratopological group is dyadic. The answer is yes: a
Tychonoff space is Hausdorff, so this follows from `TbeOp3236.proved`. Whether such sets are
Dugundji, the other part of Problem 10.3.4, is not addressed.

The general Hausdorff argument (`TbeOp3236.proved`) was written by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean; the reduction in this file was written
by Claude. No published source recording this answer was found. Not claimed as new; not checked
by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2358

/-- Every nonempty compact `G_δ` subset of a Tychonoff paratopological group is dyadic. -/
theorem proved :
    ArhangelskiiTkachenkoGroups2.CompactGDeltaInTychonoffParatopologicalGroupDyadic := by
  intro G _ _ K hG hT hK hn hg
  exact TbeOp3236.proved G K hG inferInstance hK hn hg

end TopologyByExample.OpenProblems.Solutions.TbeOp2358
