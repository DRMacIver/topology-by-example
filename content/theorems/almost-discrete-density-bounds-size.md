---
name: 'Density bounds the size of an almost discrete space'
kind: implication
hypotheses: [almost-discrete, density-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.Cardinals.Standard.mk_le_continuum_of_almostDiscrete
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) space of
[density at most $\mathfrak c$](../properties/density-at-most-c.md) has
[cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

Take a dense set of size at most $\mathfrak c$. It meets every open singleton,
so at most one point lies outside it. $\blacksquare$
