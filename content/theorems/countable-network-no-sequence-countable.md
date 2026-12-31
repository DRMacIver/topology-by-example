---
name: Spaces with a countable network and no injective convergent sequence are countable
kind: implication
hypotheses: [countable-network, ~has-nontrivial-convergent-sequence]
conclusion: countable
status: lean
lean: TopologyByExample.NodecOrbit.Network.countable_of_network
---
## Statement

Every space with a [countable network](../properties/countable-network.md)
and [no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [countable](../properties/countable.md).

## Proof

A countable network is a countable union of finite layers.
It makes the space [hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md).
The [Lindelöf case](lindelof-network-no-sequence-countable.md)
now applies. $\blacksquare$
