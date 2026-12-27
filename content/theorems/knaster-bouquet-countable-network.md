---
name: 'Countable networks of Knaster–Kuratowski bouquets'
kind: transfer
operator: knaster-bouquet
clauses:
  - [~arg1.countable, result.countable-network]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.countable_network
lean_proof: >-
  fun _ ↦ TopologyByExample.KnasterDowkerBouquet.countable_network X
---
## Statement

The [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md)
over a [countable](../properties/countable.md) space has a
[countable network](../properties/countable-network.md).

## Proof

The [network weight formula](knaster-bouquet-network-weight.md)
gives $\aleph_0$. $\blacksquare$
