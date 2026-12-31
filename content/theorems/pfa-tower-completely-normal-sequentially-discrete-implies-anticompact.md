---
name: 'Completely normal sequentially discrete spaces are anticompact under $\mathsf{PFA}$ and $\mathfrak t=\mathfrak c$'
kind: implication
hypotheses: [completely-normal, sequentially-discrete]
conclusion: anticompact
axioms: [pfa, tower-number-continuum]
status: lean
lean: TopologyByExample.anticompactSpace_of_pfa_tower_completelyNormal
lean_proof: "TopologyByExample.anticompactSpace_of_pfa_tower_completelyNormal (TopologyByExample.SetTheory.PFAFor.base a1) a2"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and [$\mathfrak t=\mathfrak c$](../axioms/tower-number-continuum.md). Every [completely normal](../properties/completely-normal.md) [sequentially discrete](../properties/sequentially-discrete.md) space is [anticompact](../properties/anticompact.md).

## Proof

A compact subspace inherits complete normality and sequential discreteness. By the [sequential compactness of completely normal compact spaces](pfa-tower-compact-completely-normal-implies-sequentially-compact.md) under the same hypotheses it is sequentially compact. A [sequentially compact sequentially discrete space is finite](sequentially-discrete-sequentially-compact-implies-finite.md). $\blacksquare$
