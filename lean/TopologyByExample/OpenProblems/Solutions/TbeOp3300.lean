/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1173.SequentiallyComplete

/-!
# TBE-OP-3300: a metabelian sequentially complete totally minimal group need not be compact

We disprove `RecentProgress3Part1.MetabelianSequentiallyCompleteTotallyMinimalIsCompact`, the
metabelian case of Question 8.17(iii) of D. Dikranjan and M. Megrelishvili (*Minimality conditions
in topological groups*, Recent Progress in General Topology III, 2014). The question was read in
the authors' October 2013 version of the survey, not in the published edition. Question 8.17(ii)
asks whether every solvable (in particular, metabelian) countably compact totally minimal group
is compact, and (iii) asks whether "countably compact" can be weakened to "sequentially complete"
also in the nilpotent (solvable, metabelian) case: is every metabelian sequentially complete totally
minimal group compact? A group is sequentially complete if every Cauchy sequence converges.

The answer is no, witnessed by the group `Iso⁺(ℂ) ≅ ℂ ⋊ 𝕋` of orientation-preserving
isometries of the plane. W. Xi and M. Shlossberg (*C-minimal topological groups*, Forum Math.
33 (2021); arXiv:2010.03208, Remark 3.12 and Example 3.13; read directly) present it as a
metabelian totally minimal Lie group that is not compact, answering Question 3.10(b) of the same
survey; they do not mention Question 8.17. That it also answers Question 8.17(iii) is a direct
consequence (a Lie group is complete, hence sequentially complete) that is not stated in their
paper. The proof of total minimality used here
(`TbeOp1173.PlaneMotion.isOpenMap_of_continuous_surjective`) is the agents' own elementary
argument and may differ from the references Xi and Shlossberg cite; sequential completeness and
non-compactness are checked directly (`TbeOp1173.PlaneMotion.isSequentiallyCompleteGroup`,
`TbeOp1173.PlaneMotion.not_compactSpace`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3300

open TopologyByExample.OpenProblems

/-- **TBE-OP-3300** fails: the plane motion group `ℂ ⋊ 𝕋` is a metabelian, sequentially complete,
totally minimal topological group that is not compact. -/
theorem disproved :
    ¬ RecentProgress3Part1.MetabelianSequentiallyCompleteTotallyMinimalIsCompact := fun h ↦
  TbeOp1173.PlaneMotion.not_compactSpace (h TbeOp1173.PlaneMotion
    TbeOp1173.PlaneMotion.isSequentiallyCompleteGroup
    TbeOp1173.PlaneMotion.isTotallyMinimalGroup TbeOp1173.PlaneMotion.isMetabelianGroup)

end TopologyByExample.OpenProblems.Solutions.TbeOp3300
