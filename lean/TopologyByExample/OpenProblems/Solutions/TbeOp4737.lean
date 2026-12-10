/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FedorchukDim.Rank

/-!
# TBE-OP-4737: `tr-L-Ind` is monotone under homotopy domination on normal spaces

We prove `QagtPartQ1.FedorchukHomotopyDominatedMonotoneTrLInd`: if `L₁` and `L₂` are
ANR-compacta and `L₁` is homotopy dominated by `L₂`, then `tr-L₂-Ind X ≤ α` implies
`tr-L₁-Ind X ≤ α` for every normal `T₁` space `X` and ordinal `α`. This is Question 3.3 of
V. V. Fedorchuk, *Questions on dimensions modulo simplicial complexes. III. Transfinite
dimensions*, Questions Answers Gen. Topology 28 (2010) 109–132, where Proposition 3.4 proves the
hereditarily normal case. The source states the question for classes of ANR-compacta
(Definition 3.3 there); the catalogue statement is for single compacta, and the class version is
`FedorchukDim.classTrLIndLe_of_dominated`, proved by the same argument. The `T₁` hypothesis is
not used.

The correction-on-the-given-domain argument (`exists_correction`) was proposed by an AI model
(OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and was checked by the agents and
by Lean. It is not claimed to be new, and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4737

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.FedorchukDim

/-- **TBE-OP-4737.** Homotopy domination of ANR-compacta `L₁ ≤_h L₂` gives
`tr-L₁-Ind X ≤ tr-L₂-Ind X` on every normal `T₁` space. -/
theorem proved : QagtPartQ1.FedorchukHomotopyDominatedMonotoneTrLInd := by
  intro L₁ L₂ X _ _ _ α hL₁ _ hdom _ _ h
  exact trLIndLe_of_dominated hL₁ hdom h

end TopologyByExample.OpenProblems.Solutions.TbeOp4737
