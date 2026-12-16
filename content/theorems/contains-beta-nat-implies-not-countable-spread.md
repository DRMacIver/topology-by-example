---
name: A copy of $\beta\mathbb N$ precludes countable spread
kind: implication
hypotheses: [contains-beta-nat]
conclusion: ~countable-spread
status: lean
lean: TopologyByExample.ContainsBetaNat.not_spread
---
## Statement

A space [containing a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md) cannot have [countable spread](../properties/countable-spread.md).

## Proof

The image of a [discrete subspace of cardinality $\mathfrak c$](../spaces/stone-cech-naturals/results/discrete-subspace-continuum.md) remains discrete and uncountable. $\blacksquare$
