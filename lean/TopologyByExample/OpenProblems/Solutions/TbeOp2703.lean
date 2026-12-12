/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2703.Charts
public import TopologyByExample.OpenProblems.Solutions.TbeOp2703.WijsmanFailure

/-!
# A Baire Vietoris hyperspace with a non-Baire Wijsman hyperspace

J. Cao, *Three open problems on the Wijsman topology* (Questions and Answers in General
Topology 35 (2017)), Question 4.9, asks whether, for a metrizable space `X` whose Vietoris
hyperspace of nonempty closed sets is Baire, the Wijsman hyperspace `(2^X, T_W(d))` must be Baire
for every compatible metric `d`. As formalized, the answer is no (`disproved`).

The space is the metric sum `Whole` of countably many components at mutual distance four. The
`i`th component is the auxiliary metric space of `WijsmanBaire/AuxSpace.lean` over a block: the
Cao–Tomita space for the constant family with value `tail i`, where the tails `tail i` are unions
of all but finitely many of countably many disjoint stationary subsets of `𝔠⁺`, so that no ordinal
lies in infinitely many tails.

* The Wijsman hyperspace of `Whole` is not Baire (`not_baire_wijsman`): it maps onto a product of
  the hyperspaces of the blocks, each with an added isolated point, which is not Baire because a
  point in a countable intersection of dense open sets would force one ordinal into infinitely
  many tails.
* The Vietoris hyperspace of `Whole` is Baire (`baireSpace_vietoris_whole`): every nonempty open
  set meets the range of a continuous open map from a finite product of block hyperspaces, and
  these finite products are Baire by a fusion argument with a stationary-set reflection
  (`baireSpace_blocks`), since a finite set of tails has a common stationary subset.

The construction and the outline of both halves were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra), which formalized the Wijsman half and parts of the Vietoris half; the Vietoris half
was completed by Claude. The stationary-set method for the blocks is that of J. Cao and
A. H. Tomita (*Baire spaces, Tychonoff powers and the Vietoris topology*, Proc. Amer. Math. Soc.
135 (2007)), as formalized in `WijsmanBaire/`. No published source recording this answer was
found; it is not claimed as new, and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman); partial proof written by OpenAI's Codex (GPT-6.2 Astra), completed by
Claude.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2703

/-- Cao's Question 4.9 has a negative answer: the metric sum `Whole` has a Baire Vietoris
hyperspace and a non-Baire Wijsman hyperspace for its metric. -/
theorem disproved : ¬ QagtPartQ2.CaoZsilinszkyVietorisBaireImpliesAllWijsmanBaire := fun h ↦
  not_baire_wijsman (h Whole inferInstance baireSpace_vietoris_whole inferInstance rfl)

end TopologyByExample.OpenProblems.Solutions.TbeOp2703
