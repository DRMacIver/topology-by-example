---
name: Countable tightness and sequential discreteness with KC square under PFA and the tower hypothesis
kind: implication
hypotheses: [kc-square, countable-tightness, sequentially-discrete]
conclusion: anticompact
axioms: [pfa, tower-number-continuum]
status: lean
lean: TopologyByExample.CompactHausdorff.anticompact_of_pfa_tower_kcSquare
lean_proof: "TopologyByExample.CompactHausdorff.anticompact_of_pfa_tower_kcSquare (TopologyByExample.SetTheory.PFAFor.base a1) a2"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and [$\mathfrak t=\mathfrak c$](../axioms/tower-number-continuum.md). Every [countably tight](../properties/countable-tightness.md) [sequentially discrete](../properties/sequentially-discrete.md) space with [KC square](../properties/kc-square.md) is [anticompact](../properties/anticompact.md).

## Proof

Every compact subspace is Hausdorff by the KC square property. It inherits countable tightness and sequential discreteness. By [sequentiality under the same hypotheses](pfa-tower-sequential.md) it is sequential. Every subset is then closed, since convergent sequences are eventually constant. A compact discrete space is finite. $\blacksquare$
