---
name: Singleton networks in σ-discrete nodec spaces
kind: implication
hypotheses: [nodec, t-d, sigma-discrete, countable-chain-condition]
conclusion: sigma-locally-finite-network
status: lean
lean: TopologyByExample.NodecSpace.network_of_ccc
---
## Statement

Every [σ-discrete](../properties/sigma-discrete.md)
[nodec](../properties/nodec.md) [$T_D$](../properties/t-d.md) space
satisfying the [countable chain condition](../properties/countable-chain-condition.md)
has a [σ-locally finite network](../properties/sigma-locally-finite-network.md).

## Proof

Take a countable cover by discrete sets and remove the isolated
points of the space from each member. Each remaining set $D$ is
[closed](nodec-td-discrete-closed.md), so the singletons of its
points form a locally finite family. Indeed, outside $D$ its
complement is a neighbourhood, and at each point of $D$ there is
a neighbourhood meeting $D$ only there.

There are only countably many isolated points by the countable chain
condition. Add their singletons, one per family. We now have a
countable union of locally finite families containing all singletons,
and hence a network. $\blacksquare$
