---
name: The cardinal bound from an embedded $\beta\mathbb N$
kind: implication
hypotheses: [contains-beta-nat]
conclusion: ~cardinality-less-than-2-to-c
status: lean
lean: TopologyByExample.ContainsBetaNat.size
---
## Statement

A space [containing a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md) cannot have [cardinality less than $2^{\mathfrak c}$](../properties/cardinality-less-than-2-to-c.md).

## Proof

The embedding is injective and the [domain has cardinality $2^{\mathfrak c}$](../spaces/stone-cech-naturals/results/cardinality.md). $\blacksquare$
