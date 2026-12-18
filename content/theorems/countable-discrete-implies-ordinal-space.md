---
name: Countable discrete spaces are ordinal spaces
kind: implication
hypotheses: [countable, discrete]
conclusion: ordinal-space
status: lean
lean: TopologyByExample.SmallPropertySets.ordinalTopologySpace_of_countable_discrete
---
## Statement

Every [countable](../properties/countable.md) [discrete](../properties/discrete.md) space is an [ordinal space](../properties/ordinal-space.md).

## Proof

If the space is empty, the empty order induces its topology. Otherwise it admits a bijection to a subset of $\mathbb{N}$, whose inherited well-order has the discrete order topology because every element has at most finitely many predecessors and is either minimal or an immediate successor. $\blacksquare$
