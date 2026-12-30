---
name: 'Hausdorff nodec spaces of countable spread are countable under Martin''s axiom'
kind: implication
hypotheses: [t2, countable-spread, nodec]
conclusion: countable
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.spread
---
## Statement

Assume $\mathsf{MA}(\aleph_1)$. Every Hausdorff nodec space
of [countable spread](../properties/countable-spread.md) is countable.

## Proof

Countable spread gives the
[countable chain condition](countable-spread-implies-countable-chain-condition.md)
and [countable extent](countable-spread-implies-countable-extent.md).
Apply the [subspace theorem](martin-nodec-ccc-countable-extent-subspaces.md)
to the whole space. $\blacksquare$
