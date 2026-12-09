/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeGroups.FreeTychParatopExists

/-!
# TBE-OP-3244: the free Tychonoff paratopological group of a compact space need not be σ-compact

We disprove `ArhangelskiiTkachenkoGroups2.FreeParatopologicalGroupCompactIsSigmaCompact` (Open
Problem 7.4.3, second part, of Arhangel'skii and Tkachenko, *Topological Groups and Related
Structures*): for the one-point compactification `αD` of an uncountable discrete space `D`, the
free Tychonoff paratopological group `FPG(αD)` exists
(`FreeTychParatop.isFreeTychParatopGroup_onePoint`) and is not even `σ`-bounded
(`FreeParatopCompact.not_isSigmaBoundedSpace`), hence not `σ`-compact.

M. Tkachenko's report (Questions Answers Gen. Topology 37 (2019), item 44) records a negative
answer to both parts of Problem 7.4.3 by F. Lin, C. Liu, S. Lin and Ş. Cobzaş (Topology Appl. 183
(2015), Example 6.12). The witness and the argument here (a homomorphism onto a cone-ordered
paratopological group on `ℤ^(D)`) are our own and are not taken from that paper.
We read the report but not the 2015 paper, which we know only through a summary of its text
prepared by OpenAI's Codex: according to that summary, their Example 6.12 uses an uncountable
compact metrizable space and the closed discreteness of the inverses of the generators.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3244

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open TopologyByExample.FreeParatopCompact

/-- The free Tychonoff paratopological group of a compact Hausdorff space need not be
`σ`-compact. -/
theorem disproved : ¬ FreeParatopologicalGroupCompactIsSigmaCompact := fun h => by
  have hG := FreeTychParatop.isFreeTychParatopGroup_onePoint DiscreteReal
  have := h _ _ _ inferInstance inferInstance hG
  exact not_isSigmaBoundedSpace hG isSigmaBoundedSpace_of_sigmaCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp3244
