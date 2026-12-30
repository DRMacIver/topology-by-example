---
name: 'If $\mathsf{MA}(\aleph_1)$, Hausdorff nodec spaces of countable spread are countable'
kind: implication
hypotheses: [countable-spread, t2, nodec]
conclusion: countable
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.spread
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [Hausdorff](../properties/t2.md) [nodec](../properties/nodec.md) space of
[countable spread](../properties/countable-spread.md) is
[countable](../properties/countable.md).

## Proof

Countable spread gives the
[countable chain condition](countable-spread-implies-countable-chain-condition.md)
and [countable extent](countable-spread-implies-countable-extent.md).
Apply the [subspace theorem](martin-nodec-ccc-countable-extent-subspaces.md)
to the whole space. $\blacksquare$
