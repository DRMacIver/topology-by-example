---
name: 'If $\mathsf{MA}(\aleph_1)$, subspaces of countable extent in Hausdorff ccc nodec spaces are countable'
kind: general
concerns:
  properties: [t2, countable-chain-condition, nodec, countable-extent, countable]
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.subspaces
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
In a [Hausdorff](../properties/t2.md) [nodec](../properties/nodec.md) space satisfying the
[countable chain condition](../properties/countable-chain-condition.md),
every subspace of [countable extent](../properties/countable-extent.md)
is [countable](../properties/countable.md).

## Proof

Every uncountable subspace contains an
[uncountable subset nowhere dense in the ambient space](martin-hausdorff-ccc-uncountable-nowhere-dense.md).
All subsets of this nowhere dense set are closed by the nodec
property. It is therefore closed discrete in the subspace. $\blacksquare$
