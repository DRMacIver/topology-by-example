---
name: Finite chains over a non-Baire space
family: dense-finite-chains
hypothesis: [nonbaire]
order: 2
witness: {A: TopologyByExample.FibreChain.grid}
witness_proofs:
  nonbaire: TopologyByExample.FibreChain.grid_not_baire
example: 'the rational grid with distinct positive labels on a countable dense set'
example_name: the densely labelled rational grid
construction: base
forms:
  subject: a space of finite chains over a non-Baire space
---
## Definition

Use the [finite chains](../../families/dense-finite-chains/index.md)
over a space that fails the Baire property. For example, the
[rational grid](../rational-grid/index.md) is a nonempty
[countable union of nowhere dense lines](../rational-grid/second-category.md).
