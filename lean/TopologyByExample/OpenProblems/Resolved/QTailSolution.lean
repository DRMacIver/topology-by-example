/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.OpenProblems.Resolved.QTailAmbient
import TopologyByExample.OpenProblems.Resolved.QTailGroup

/-!
# A Hausdorff group that is a q-space and whose square is not

This answers TBE-OP-2814, Arhangel'skii and Tkachenko, *Topological Groups
and Related Structures* (2008), Problem 6.9.4, p. 395.

The starting group comes from Lucas Wiman's formalization for TBE-OP-0051,
combining A. H. Tomita, Topology Appl. 259 (2019), Theorem 10,
doi:10.1016/j.topol.2019.02.040, with the formalized construction of
J. T. Fraga and V. de O. Rodrigues, arXiv:2608.17317 (preprint).

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Resolved.QTail

private theorem q_of_cc (X : Type) [TopologicalSpace X] [CountablyCompactSpace X] :
    IsQSpace X := by
  intro x
  refine ⟨fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, mem_univ _⟩, fun s _ ↦ ?_⟩
  obtain ⟨y, _, hy⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt s (by simp)
  exact ⟨y, hy⟩

/-- TBE-OP-2814, negative in ZFC, already for the square of one
countably compact Hausdorff group. -/
public theorem op2814 : ¬ ProductOfTwoQSpaceGroupsIsQSpace := by
  intro h
  obtain ⟨K, _, _, S, _, _, _, _, bad⟩ := ambient
  have := cc S
  have hq := q_of_cc (tails S)
  exact bad (reflected S (h (tails S) (tails S) inferInstance inferInstance hq
    inferInstance inferInstance hq))

end TopologyByExample.OpenProblems.Resolved.QTail
