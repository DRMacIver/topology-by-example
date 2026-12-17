---
name: 'Countability of the index of a Knaster–Kuratowski bouquet'
kind: transfer
operator: knaster-bouquet
clauses:
  - [~result.countable-chain-condition, arg1.countable]
  - [~result.lindelof, arg1.countable]
status: lean
lean: TopologyByExample.MediumCluster10.knasterBouquet_not_ccc
lean_proof: "⟨fun h ↦ Classical.byContradiction fun hn ↦ TopologyByExample.MediumCluster10.knasterBouquet_not_ccc hn h, fun h ↦ Classical.byContradiction fun hn ↦ TopologyByExample.MediumCluster10.knasterBouquet_not_lindelofSpace hn h⟩"
---
## Statement

If a [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md) is Lindelöf or satisfies the countable chain
condition, its base is countable.

## Proof

The petals are disjoint nonempty open sets. Choose the same interior
fan point in each petal. The chosen points form a closed discrete set,
since uniformly small apex balls and base collars miss them all.
A closed discrete subspace of a Lindelöf space is countable. $\blacksquare$
