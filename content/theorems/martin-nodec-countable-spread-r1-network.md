---
name: 'If $\mathsf{MA}(\aleph_1)$, R₁ nodec spaces of countable spread have a countable network'
kind: implication
hypotheses: [countable-spread, r1, nodec]
conclusion: countable-network
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.r1_network
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [$R_1$](../properties/r1.md)
[nodec](../properties/nodec.md) space of
[countable spread](../properties/countable-spread.md) has a
[countable network](../properties/countable-network.md).

## Proof

Use the [countably many indistinguishability classes](martin-nodec-countable-spread-quotient.md).
The class of any point lies in every neighbourhood of the point. $\blacksquare$
