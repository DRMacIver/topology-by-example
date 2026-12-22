---
name: Open sheets over a contractible Baire space with a point lacking a compact neighbourhood
family: connected-sheets
hypothesis: [contractible, baire, nonlocal]
order: 2
witness: {A: TopologyByExample.FibreChain.hedgehog}
witness_proofs:
  contractible: TopologyByExample.FibreChain.hedgehog_contracts
  baire: TopologyByExample.FibreChain.hedgehog_baire
  nonlocal: TopologyByExample.FibreChain.hedgehog_not_weak
example: 'the countable metric hedgehog with sheets over a countable base of connected open sets'
example_name: the countable metric hedgehog with open sheets
construction: base
forms:
  subject: a space of open sheets over a contractible Baire space with a point lacking a compact neighbourhood
---
## Definition

Take [open sheets over connected neighbourhoods](../../families/connected-sheets/index.md)
of a contractible Baire space with a point lacking a compact
neighbourhood. For example, the
[countable metric hedgehog](../countable-metric-hedgehog/index.md)
is completely metrizable and contracts to the origin. Every neighbourhood
of the origin meets all the spines at a common positive distance from
the origin. The resulting uniformly separated set precludes compactness.
