/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FedorchukDim.Rank

/-!
# TBE-OP-4704: `L-Ind` is monotone under homotopy domination on normal spaces

We prove `QagtPartQ1.FedorchukHomotopyDominatedMonotoneLInd`: if `L₁` and `L₂` are
ANR-compacta and `L₁` is homotopy dominated by `L₂`, then `L₂-Ind X ≤ n` implies
`L₁-Ind X ≤ n` for every normal `T₁` space `X`. This is Question 8.5 of V. V. Fedorchuk,
*Questions on dimensions modulo simplicial complexes. I. Finite-dimensional spaces*, Questions
Answers Gen. Topology 28 (2010) 1–25, where Proposition 8.4 proves the hereditarily normal case.
The source states the question for classes of ANR-compacta (`ℒ₁ ≤_h ℒ₂`: every member of `ℒ₁`
is dominated by some member of `ℒ₂`); the catalogue statement is for single compacta, and the class
version is `FedorchukDim.classLIndLe_of_dominated`, proved by the same argument. The `T₁` hypothesis
is not used.

The correction-on-the-given-domain argument (`exists_correction`) was proposed by an AI model
(OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and was checked by the agents and
by Lean. It is not claimed to be new, and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4704

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.FedorchukDim

/-- **TBE-OP-4704.** Homotopy domination of ANR-compacta `L₁ ≤_h L₂` gives
`L₁-Ind X ≤ L₂-Ind X` on every normal `T₁` space. -/
theorem proved : QagtPartQ1.FedorchukHomotopyDominatedMonotoneLInd := by
  intro L₁ L₂ X _ _ _ n hL₁ _ hdom _ _ h
  exact lIndLe_of_dominated hL₁ hdom h

end TopologyByExample.OpenProblems.Solutions.TbeOp4704
