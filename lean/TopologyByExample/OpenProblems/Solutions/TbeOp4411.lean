/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeGroups.FreeTychParatopExists

/-!
# TBE-OP-4411: `FPG(X)` can fail to be `σ`-bounded although `X` is

We disprove `ArhangelskiiTkachenkoGroups2.FreeParatopologicalGroupSigmaBoundedIffBase` (Open
Problem 7.5.2 of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*): the
one-point compactification `αD` of an uncountable discrete space is compact, hence `σ`-bounded,
but its free Tychonoff paratopological group is not `σ`-bounded
(`FreeParatopCompact.not_isSigmaBoundedSpace`).

M. Tkachenko's report (Questions Answers Gen. Topology 37 (2019), item 46) records a negative
answer by F. Lin, C. Liu, S. Lin and Ş. Cobzaş (Topology Appl. 183 (2015)). The witness and the
argument here are our own and are not taken from that paper.
We read the report but not the 2015 paper, which we know only through a summary of its text
prepared by OpenAI's Codex: according to that summary, their Example 6.12 uses an uncountable
compact metrizable space and the closed discreteness of the inverses of the generators.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4411

open Set
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open TopologyByExample.FreeParatopCompact

/-- `FPG(X)` need not be `σ`-bounded when `X` is (even compact). -/
theorem disproved : ¬ FreeParatopologicalGroupSigmaBoundedIffBase := fun h => by
  have hG := FreeTychParatop.isFreeTychParatopGroup_onePoint DiscreteReal
  refine not_isSigmaBoundedSpace hG ((h _ _ _ inferInstance hG).2 ?_)
  exact ⟨fun _ => univ, fun _ => isBoundedSubset_univ, iUnion_const _⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4411
