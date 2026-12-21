---
name: Open sheets over a non-Baire space
family: connected-sheets
hypothesis: [nonbaire]
order: 1
witness: {A: TopologyByExample.FibreChain.grid}
witness_proofs:
  nonbaire: TopologyByExample.FibreChain.grid_not_baire
example: 'the rational grid with sheets over a countable base of connected open sets'
example_name: the rational grid with open sheets
construction: base
forms:
  subject: a space of open sheets over a non-Baire space
---
## Definition

Take [open sheets over connected neighbourhoods](../../families/connected-sheets/index.md)
of a space failing the Baire property. One example is the
[rational grid](../rational-grid/index.md). It is covered by
[countably many nowhere dense lines](../rational-grid/second-category.md).
