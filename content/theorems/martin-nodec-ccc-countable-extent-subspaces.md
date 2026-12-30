---
name: 'Subspaces of countable extent in Hausdorff ccc nodec spaces under Martin''s axiom'
kind: general
concerns:
  properties: [t2, countable-chain-condition, nodec, countable-extent, countable]
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.subspaces
---
## Statement

Assume $\mathsf{MA}(\aleph_1)$. In a Hausdorff
[nodec](../properties/nodec.md) space with the countable chain
condition, every subspace of countable extent is countable.

## Proof

Every uncountable subspace contains an
[uncountable subset nowhere dense in the ambient space](martin-hausdorff-ccc-uncountable-nowhere-dense.md).
All subsets of this nowhere dense set are closed by the nodec
property. It is therefore closed discrete in the subspace. $\blacksquare$
