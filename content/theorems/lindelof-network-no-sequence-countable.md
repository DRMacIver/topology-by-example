---
name: 'Lindelöf spaces with a σ-locally finite network and no injective convergent sequence are countable'
kind: implication
hypotheses: [sigma-locally-finite-network, lindelof, ~has-nontrivial-convergent-sequence]
conclusion: countable
status: lean
lean: TopologyByExample.NodecOrbit.Network.countable
---
## Statement

Every [Lindelöf](../properties/lindelof.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
and [no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [countable](../properties/countable.md).

## Proof

The [Lindelöf degree bound](network-injective-sequence-degree.md)
gives $|X|\le L(X)=\aleph_0$. No separation axiom is needed. $\blacksquare$
