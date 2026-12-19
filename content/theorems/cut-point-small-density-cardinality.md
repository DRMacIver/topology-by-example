---
name: Cardinality of cut-point spaces of density at most the continuum
kind: implication
hypotheses: [cut-point-space, density-at-most-c]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.CutPointSpace.cardinality_of_small_density
---
## Statement

Every [cut-point space](../properties/cut-point-space.md) of
[density at most the continuum](../properties/density-at-most-c.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Choose a dense set $D$ of cardinality at most $\mathfrak c$.
The [separation argument](cut-point-separable-cardinality.md) recovers
each point outside $D$ as the unique point common to the closures
of two subsets of $D$. This argument uses only density. There are at
most $2^{\mathfrak c}$ such pairs, giving the bound. $\blacksquare$
