---
name: Alexandrov R₀ spaces satisfying ccc have a countable network
kind: implication
hypotheses: [r0, alexandrov, countable-chain-condition]
conclusion: countable-network
status: lean
lean: TopologyByExample.countableNetwork_of_r0_alexandrov_ccc
---
## Statement

Every [Alexandrov](../properties/alexandrov.md)
[R₀](../properties/r0.md) space satisfying the
[countable chain condition](../properties/countable-chain-condition.md)
has a [countable network](../properties/countable-network.md).

## Proof

In an Alexandrov space each point has a least open neighbourhood,
consisting of the points above it in the specialisation preorder.
By R₀ the preorder is symmetric, so these sets are its equivalence
classes. Distinct classes are disjoint, so ccc gives only countably
many of them. They form a network. $\blacksquare$
