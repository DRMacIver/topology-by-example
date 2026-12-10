/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FedorchukDim.LargeIndBridge
public import TopologyByExample.OpenProblems.Solutions.TbeOp4701

/-!
# TBE-OP-4602: `L-Ind = Ind` for a disconnected ANR-compactum `L`

We prove `QagtPartQ1.FedorchukDisconnectedLIndEqualsLargeInd`: for every disconnected
ANR-compactum `L`, every normal `T₁` space `X` and every `n : ℕ`, `L-Ind X ≤ n` if and only if
`Ind X ≤ n`. This answers Question 8.4 of V. V. Fedorchuk, *Questions on dimensions modulo
simplicial complexes. I. Finite-dimensional spaces*, Questions Answers Gen. Topology 28 (2010)
1–25, where Theorem 8.7 gives `L-Ind X ≤ Ind X` for every normal `X` and Theorem 8.10 gives
equality for hereditarily normal `X` when the class contains a disconnected compactum. The
transfinite analogue is Question 3.4 of V. V. Fedorchuk, *Questions on dimensions modulo
simplicial complexes. III. Transfinite dimensions*, Questions Answers Gen. Topology 28 (2010)
109–132 (Theorem 3.11); see `TbeOp4701`.

The Lean statement takes a single disconnected `L`, while the source asks about a class `ℒ` of
ANR-compacta containing a disconnected one. The class question reduces to the single one: if
`L ∈ ℒ` is disconnected, then `Ind X = {L}-Ind X ≤ ℒ-Ind X ≤ Ind X` by Fedorchuk's
Proposition 8.3 and Theorem 8.7.

The answer to the question as printed also follows from results stated in the source (Theorem 8.7,
and `S⁰-Ind = Ind`, which is Proposition 7.2 in the language of partitions) together with the
elementary remark that a retract `L₁` of `L₂` satisfies `L₁-Ind X ≤ L₂-Ind X`, since `S⁰` is a
retract of every disconnected compactum.

The proof here is a chain of equivalences:
`L-Ind X ≤ n` is the finite relational form `FinRel (LStep L) n`, which agrees with the ordinal
form at `n` (`finRel_iff_ordRel`); that is equivalent to the ordinal form of `trInd X ≤ n` by the
argument of `TbeOp4701`; back to the finite relational form of `Ind`, and finally to the recursive
`LargeInductiveDimLe n X` (`largeInductiveDimLe_iff_finRel`).

The two-colour/frontier argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra)
asked for help on this problem, and was checked by the agents and by Lean; the heredity built
into the relation and the reduction between the finite and ordinal forms are the agents' own
arrangement. The result is not claimed as new, and this proof has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.FedorchukDim

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4602

/-- **TBE-OP-4602.** For a disconnected ANR-compactum `L`, `L-Ind X = Ind X` for every normal
`T₁` space `X`. -/
theorem proved : QagtPartQ1.FedorchukDisconnectedLIndEqualsLargeInd := by
  intro L X _ _ n hL hdisc hN _
  have e : QagtPartQ1.LIndLe n L X ↔ FinRel (LStep L (X := X)) n := Iff.rfl
  rw [e, finRel_iff_ordRel _ lStep_mono lStep_empty,
    TbeOp4701.ordRel_lStep_iff_ordRel_indStep hL hdisc,
    ← finRel_iff_ordRel _ indStep_mono indStep_empty, largeInductiveDimLe_iff_finRel]

end TopologyByExample.OpenProblems.Solutions.TbeOp4602
