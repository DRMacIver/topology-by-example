/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1173.Properties

/-!
# TBE-OP-1579: a metabelian totally minimal group need not be precompact

We disprove `RecentProgress3Part1.MetabelianTotallyMinimalGroupIsPrecompact`,
the metabelian case of Question 3.10(b) of Dikranjan and Megrelishvili (*Recent Progress in
General Topology III*, Chapter 6): is every
metabelian totally minimal topological group precompact?

The answer is no. W. Xi and M. Shlossberg (*C-minimal topological groups*, Forum Math. 33
(2021); arXiv:2010.03208, Remark 3.12 and Example 3.13; read directly) answer the question with
the group `Iso⁺(ℂ) ≅ ℂ ⋊ 𝕋` of orientation-preserving isometries of the plane, with the circle
acting on `ℂ` by multiplication: a metabelian totally minimal Lie group that is not compact. They
cite M. Mayer (1997, Examples 2.6(i)) and T. Banakh (*Categorically closed topological groups*,
2017, Theorem 13) for its total minimality; neither paper was read. The proof of total minimality
here (`TbeOp1173.PlaneMotion.isOpenMap_of_continuous_surjective`) is the agents' own elementary
argument and may differ from those references. The group is not precompact because it is locally
compact and not compact; this is checked directly, from the unbounded translation parts.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1579

open TopologyByExample.OpenProblems

/-- **TBE-OP-1579** fails: the plane motion group `ℂ ⋊ 𝕋` is a metabelian totally minimal
topological group that is not precompact. -/
theorem disproved : ¬ RecentProgress3Part1.MetabelianTotallyMinimalGroupIsPrecompact := fun h ↦
  TbeOp1173.PlaneMotion.not_isPrecompactGroup
    (h TbeOp1173.PlaneMotion TbeOp1173.PlaneMotion.isTotallyMinimalGroup
      TbeOp1173.PlaneMotion.isMetabelianGroup)

end TopologyByExample.OpenProblems.Solutions.TbeOp1579
