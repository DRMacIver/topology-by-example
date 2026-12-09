/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Solutions.TbeOp0221
public import TopologyByExample.OpenProblems.Solutions.TbeOp0221.Bridge

/-!
# TBE-OP-1415: the product of two Scott-sober dcpos need not be Scott-sober

Question 4.6 of X. Xu and D. Zhao, *Some open problems on well-filtered spaces and sober
spaces* (arXiv:2005.00539, read directly), asks: if `P` and `Q` are
dcpos whose Scott spaces are sober, must the Scott space of the product poset `P × Q` be sober?
This is the same question as TBE-OP-0221 (Zhao's Problem 10 in Questions Answers Gen. Topology
40 (2022)), answered in the negative by H. Miao, X. Xi, X. Jia, Q. Li and D. Zhao, *Products
of two sober dcpo's need not be sober* (arXiv:2408.08587). The formalization of their example
is `TopologyByExample.OpenProblems.Solutions.TbeOp0221`.

The catalogue states the two questions with different definitions: here a dcpo is given by
`IsLUB`, and the Scott topology is any topology whose open sets are exactly the Scott-open
sets. **This file contains no new mathematics:** it proves that the generated topology
`scottTop` of TBE-OP-0221 is such a topology and that a dcpo in the sense used there is one in
the sense used here, and transfers the counterexample of
`TopologyByExample.OpenProblems.Solutions.TbeOp0221`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1415

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.TbeOp0221

variable {P : Type} [PartialOrder P]

/-- The generated Scott topology `scottTop` has exactly the Scott-open sets as open sets. -/
theorem isScottTopology_scottTop :
    SpmAndArxivSurveys.IsScottTopology (QagtPartQ3.scottTop P) := by
  intro U
  rw [scottTop_eq]
  let : TopologicalSpace P := Topology.scott P univ
  have : Topology.IsScott P univ := ⟨rfl⟩
  rw [Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ), dirSupInaccOn_univ]
  refine and_congr ⟨fun h a ha b hab ↦ h hab ha, fun h a b hab ha ↦ h a ha b hab⟩ ?_
  exact ⟨fun h D hD hdir s hs hsU ↦ h hD hdir hs hsU,
    fun h d hd hdir a ha haU ↦ h d hd hdir a ha haU⟩

/-- A dcpo in the sense of TBE-OP-0221 is a dcpo in the sense of TBE-OP-1415. -/
theorem isDCPO_of_isDcpo (h : QagtPartQ3.IsDcpo P) : SpmAndArxivSurveys.IsDCPO P := by
  intro D hD hdir
  obtain ⟨s, hs₁, hs₂⟩ := h D hD hdir
  exact ⟨s, fun a ha ↦ hs₁ a ha, fun u hu ↦ hs₂ u fun a ha ↦ hu ha⟩

/-- **TBE-OP-1415** fails: the product of two dcpos with sober Scott spaces need not have a
sober Scott space. -/
theorem disproved : ¬ SpmAndArxivSurveys.XuZhaoProductTwoScottSoberDcpos := fun h ↦
  not_sober_prod (h P₁ P₂ (QagtPartQ3.scottTop P₁) (QagtPartQ3.scottTop P₂)
    (QagtPartQ3.scottTop (P₁ × P₂)) (isDCPO_of_isDcpo (Ext.isDcpo σ₁_injective))
    (isDCPO_of_isDcpo (Ext.isDcpo σ₂_injective)) isScottTopology_scottTop
    isScottTopology_scottTop isScottTopology_scottTop P₁_sober P₂_sober)

end TopologyByExample.OpenProblems.Solutions.TbeOp1415
