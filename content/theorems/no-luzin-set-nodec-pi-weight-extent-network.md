---
name: 'Without Luzin sets, nodec spaces of countable π-weight and extent have a countable network'
kind: implication
hypotheses: [nodec, countable-pi-weight, countable-extent]
conclusion: countable-network
axioms: [~exists-luzin-set]
status: lean
lean: TopologyByExample.NodecObstruction.network
---
## Statement

Assume [there is no Luzin set](../axioms/exists-luzin-set.md).
Every [nodec](../properties/nodec.md) space of
[countable π-weight](../properties/countable-pi-weight.md)
and [countable extent](../properties/countable-extent.md)
has a [countable network](../properties/countable-network.md).

## Proof

The [countably many classes of indistinguishable points](no-luzin-set-nodec-quotient.md)
form a network, since each open set containing a point contains
its entire class. $\blacksquare$
