/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Solutions.TbeOp3236

/-!
# Compact `G_δ` subsets of Hausdorff paratopological groups are dyadic (A–T 4.1.5)

Problem TBE-OP-1495 (A. V. Arhangel'skii and M. G. Tkachenko, *Topological Groups and Related
Structures*, 2008, Open Problem 4.1.5, Hausdorff case) asks whether every compact `G_δ` subset of
a Hausdorff paratopological group is dyadic. The answer is yes: this is the statement of
`TbeOp3236.proved` without the nonemptiness hypothesis, and the empty set is dyadic by
definition. The book assumes only that topologies are `T₁`, so its unqualified question is about
`T₁` paratopological groups; that more general case is not addressed here.

The general Hausdorff argument (`TbeOp3236.proved`) was written by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean; the reduction in this file was written
by Claude. No published source recording this answer was found. Not claimed as new; not checked
by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1495

/-- Every compact `G_δ` subset of a Hausdorff paratopological group is dyadic. -/
theorem proved : ArhangelskiiTkachenkoGroups1.At415CompactGDeltaSubsetHausdorffParaDyadic := by
  intro G _ _ K hG hT hK hg
  rcases K.eq_empty_or_nonempty with he | hn
  · subst K
    exact ⟨inferInstance, inferInstance, Or.inl inferInstance⟩
  · exact TbeOp3236.proved G K hG hT hK hn hg

end TopologyByExample.OpenProblems.Solutions.TbeOp1495
