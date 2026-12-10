/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Solutions.TbeOp4268.Basic

/-!
# TBE-OP-4268: a non-normal space of scattered height two separating small closed sets

We prove `PearlTopologyProceedings2.OxfordLudwigQ3NonNormalHeightTwoSmallClosedSeparated`:
there is a non-normal Hausdorff space whose nonisolated points form a nonempty discrete set of
cardinality `λ` (here `λ = ℵ₁`), in which any two disjoint closed sets, one of cardinality less
than `λ`, have disjoint open neighbourhoods. This is Question 3 of L. Ludwig in E. Pearl (ed.),
*Problems from Topology Proceedings*, Topology Atlas, 2003, Oxford 2000 problems, p. 157. The
printed question does not fix `λ`, and it is read here existentially. The witness is the space
`TopologyByExample.OpenProblems.Solutions.TbeOp4268.Pt` of row vertices, column vertices and
isolated cells indexed by countable ordinals. For the question as printed the answer is
elementary. Ludwig's Question 4 asks for an uncountable `λ` answering his Questions 2 and 3
simultaneously; that question, and Question 3 for a prescribed `λ`, are not addressed here. No
published source recording this answer was found.

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4268

open Set TopologyByExample.OpenProblems Pt

/-- Ludwig's Question 3 has a positive answer in ZFC, with `λ = ℵ₁`. -/
theorem proved :
    PearlTopologyProceedings2.OxfordLudwigQ3NonNormalHeightTwoSmallClosedSeparated := by
  refine ⟨Pt, inferInstance, inferInstance, not_normalSpace, ⟨col ⊥, not_isOpen_singleton_col ⊥⟩,
    isDiscrete_nonIso, fun A B hA hB hAB hcard ↦ ?_⟩
  have hc : ∀ C : Set Pt,
      Cardinal.mk C < Cardinal.mk {x : Pt | ¬ IsOpen ({x} : Set Pt)} → C.Countable :=
    fun C hC ↦ Cardinal.le_aleph0_iff_set_countable.1
      (Cardinal.lt_aleph_one_iff.1 (hC.trans_le mk_nonIso_le))
  rcases hcard with hAc | hBc
  · exact exists_separation_of_countable (hc A hAc) hA hB hAB
  · obtain ⟨V, U, hV, hU, hBV, hAU, hVU⟩ :=
      exists_separation_of_countable (hc B hBc) hB hA hAB.symm
    exact ⟨U, V, hU, hV, hAU, hBV, hVU.symm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4268
