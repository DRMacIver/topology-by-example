/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FedorchukDim.TwoColour
public import TopologyByExample.OpenProblems.Solutions.FedorchukDim.AnrExtend

/-!
# TBE-OP-4701: `tr-L-Ind = trInd` for a disconnected ANR-compactum `L`

We prove `QagtPartQ1.FedorchukDisconnectedTrLIndEqualsTrInd`: for every disconnected
ANR-compactum `L`, every normal `T₁` space `X` and every ordinal `α`, `tr-L-Ind X ≤ α` if and only
if `trInd X ≤ α`. This answers Question 3.4 of V. V. Fedorchuk, *Questions on dimensions modulo
simplicial complexes. III. Transfinite dimensions*, Questions Answers Gen. Topology 28 (2010)
109–132, where Theorem 3.11 gives the equality for hereditarily normal spaces. The finite
analogue is Question 8.4 of V. V. Fedorchuk, *Questions on dimensions modulo simplicial
complexes. I. Finite-dimensional spaces*, Questions Answers Gen. Topology 28 (2010) 1–25
(Theorem 8.7: `L-Ind X ≤ Ind X` for normal `X`; Theorem 8.10: equality for hereditarily normal
`X` when the class contains a disconnected compactum); see `TbeOp4602`.

The Lean statement takes a single disconnected `L`, while the source asks about a class `ℒ` of
ANR-compacta containing a disconnected one. The class question reduces to the single one: if
`L ∈ ℒ` is disconnected, then `trInd X = tr-{L}-Ind X ≤ tr-ℒ-Ind X ≤ trInd X` by the transfinite
analogues of Fedorchuk's Proposition 8.3 and Theorem 8.7 (Theorem 3.7 of part III).

The answer to the question as printed also follows from results stated in part III (Proposition
2.4: `tr-S⁰-Ind = trInd`; Theorem 3.7: `tr-L-Ind ≤ trInd`) together with the elementary remark
that a retract `L₁` of `L₂` satisfies `tr-L₁-Ind X ≤ tr-L₂-Ind X` (compose with the inclusion and
the retraction), since `S⁰` is a retract of every disconnected compactum. The proof here is
direct (module `FedorchukDim.TwoColour` and the shared extension lemma
`FedorchukDim.exists_nhds_extension`):

* `trInd X ≤ α ⇒ tr-L-Ind X ≤ α`: restrict the `trInd` relation to closed sets; extend a map on
  `S ∩ F` over an open `O`, separate `S ∩ F` from the complement of `O` by `V`, and use the
  extension on `S ∩ V` and a constant on `S \ closure (S ∩ V)`.
* `tr-L-Ind X ≤ α ⇒ trInd X ≤ α`: colour `S ∩ F` and `S \ U` by points inside and outside a proper
  clopen subset `L₀` of `L`, extend, and take the preimage of `L₀`; the residual frontier lies in
  the residual set of the `tr-L-Ind` step. The new relation holds of closed subsets of sets in the
  old relation.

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

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4701

/-- For a disconnected ANR-compactum `L` and a normal space `X`, the relational forms of
`tr-L-Ind X ≤ α` and `trInd X ≤ α` agree. -/
theorem ordRel_lStep_iff_ordRel_indStep {L X : Type} [TopologicalSpace L] [TopologicalSpace X]
    [NormalSpace X] (hL : QagtPartQ1.IsANRCompact L) (hdisc : ¬ ConnectedSpace L)
    (α : Ordinal.{0}) : OrdRel (LStep L (X := X)) α ↔ OrdRel (IndStep (X := X)) α := by
  have : Nonempty L := hL.1
  obtain ⟨L₀, hL₀, l₀, h₀, l₁, h₁⟩ := exists_isClopen_of_not_connectedSpace hdisc
  have hext : HasNhdsExtension L X := fun A hA f hf =>
    FedorchukDim.exists_nhds_extension hL hA f hf
  exact ⟨ordRel_indStep_of_ordRel_lStep hL₀ h₀ h₁, ordRel_lStep_of_ordRel_indStep hext⟩

/-- **TBE-OP-4701.** For a disconnected ANR-compactum `L`, `tr-L-Ind X = trInd X` for every normal
`T₁` space `X`. -/
theorem proved : QagtPartQ1.FedorchukDisconnectedTrLIndEqualsTrInd := by
  intro L X _ _ α hL hdisc hN _
  exact ordRel_lStep_iff_ordRel_indStep (X := X) hL hdisc α

end TopologyByExample.OpenProblems.Solutions.TbeOp4701
