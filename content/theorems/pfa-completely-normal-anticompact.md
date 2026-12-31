---
name: 'Completely normal sequentially discrete spaces are anticompact under PFA'
kind: implication
hypotheses: [completely-normal, sequentially-discrete]
conclusion: anticompact
status: lean
axioms: [pfa]
lean: TopologyByExample.CompactHausdorff.anticompact_of_pfa_completelyNormal
lean_proof: "TopologyByExample.CompactHausdorff.anticompact_of_pfa_completelyNormal (TopologyByExample.SetTheory.PFAFor.base a1)"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Every
[completely normal](../properties/completely-normal.md)
[sequentially discrete](../properties/sequentially-discrete.md)
space is [anticompact](../properties/anticompact.md).

## Proof

A compact subspace is completely normal, so it is
[sequentially compact](pfa-completely-normal-compact-sequentially-compact.md).
As it inherits sequential discreteness, it is
[finite](sequentially-discrete-sequentially-compact-implies-finite.md). $\blacksquare$
