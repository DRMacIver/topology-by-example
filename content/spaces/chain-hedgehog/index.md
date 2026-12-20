---
name: Finite chains over a contractible Baire space with a point lacking a compact neighbourhood
family: dense-finite-chains
hypothesis: [contractible, baire, nonlocal]
order: 1
witness: {A: TopologyByExample.FibreChain.hedgehog}
witness_proofs:
  contractible: TopologyByExample.FibreChain.hedgehog_contracts
  baire: TopologyByExample.FibreChain.hedgehog_baire
  nonlocal: TopologyByExample.FibreChain.hedgehog_not_weak
example: 'the countable metric hedgehog with distinct positive labels on a countable dense set'
example_name: the densely labelled metric hedgehog
construction: base
forms:
  subject: a space of finite chains over a contractible Baire space with a point lacking a compact neighbourhood
---
## Definition

Use the [finite chains](../../families/dense-finite-chains/index.md)
over a contractible Baire space in which some point has no compact
neighbourhood.

For example, the [countable metric hedgehog](../countable-metric-hedgehog/index.md)
contracts radially to the origin and is
[completely metrizable](../countable-metric-hedgehog/completely-metrizable.md).
Every neighbourhood of the origin contains points at the same positive
distance from it on all the spines. They are uniformly separated, so
the neighbourhood cannot be compact.
