/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FedorchukDim.Rank

/-!
# TBE-OP-4705: `L-Ind` is invariant under mutual homotopy domination on normal spaces

We prove `QagtPartQ1.FedorchukHomotopyEquivPreservesLInd`: if `L₁` and `L₂` are ANR-compacta
each homotopy dominated by the other, then `L₁-Ind X ≤ n ↔ L₂-Ind X ≤ n` for every normal `T₁`
space `X`. In the statement `IsHomotopyEquivDom` is mutual homotopy domination, which is weaker
than homotopy equivalence, so this implies Question 8.3 of V. V. Fedorchuk, *Questions on
dimensions modulo simplicial complexes. I. Finite-dimensional spaces*, Questions Answers Gen.
Topology 28 (2010) 1–25, as asked (Proposition 8.4 there proves the hereditarily normal case).
The catalogue statement is for single compacta where the source states classes; the class
version is `FedorchukDim.classLIndLe_iff_of_dominated`, proved by the same argument. The proof
applies `lIndLe_of_dominated` in both directions.

The correction-on-the-given-domain argument (`exists_correction`) was proposed by an AI model
(OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and was checked by the agents and
by Lean. It is not claimed to be new, and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4705

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.FedorchukDim

/-- **TBE-OP-4705.** Mutually homotopy dominating ANR-compacta have the same `L-Ind` on every
normal `T₁` space. -/
theorem proved : QagtPartQ1.FedorchukHomotopyEquivPreservesLInd := by
  intro L₁ L₂ X _ _ _ n hL₁ hL₂ hdom _ _
  exact ⟨lIndLe_of_dominated hL₂ hdom.2, lIndLe_of_dominated hL₁ hdom.1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4705
