/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Solutions.TbeOp3236

/-!
# Compact `G_δ` subsets of Tychonoff paratopological groups are dyadic

Problem TBE-OP-2440 (Arhangel'skii's question, as recorded by M. Tkachenko, *Paratopological
and semitopological groups versus topological groups*, Recent Progress in General Topology III,
Problem 3.17) asks whether every compact `G_δ` subset of a Tychonoff paratopological group is
dyadic. The answer is yes: a Tychonoff space is Hausdorff, so this is a corollary of the
Hausdorff case `TbeOp3236.proved`; the empty set is dyadic by definition.

The argument and the proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2440

/-- Every compact Gδ subset of a Tychonoff paratopological group is dyadic. -/
theorem proved : RecentProgress3Part2.ArhangelskiiCompactGDeltaInParatopGroupDyadic := by
  intro G _ _ K hG hT hK hg
  rcases K.eq_empty_or_nonempty with he | hn
  · subst K
    exact ⟨inferInstance, inferInstance, Or.inl inferInstance⟩
  · exact TbeOp3236.proved G K hG inferInstance hK hn hg

end TopologyByExample.OpenProblems.Solutions.TbeOp2440
