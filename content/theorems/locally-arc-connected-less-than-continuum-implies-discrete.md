---
name: Locally arc-connected spaces smaller than continuum are discrete
kind: implication
hypotheses: [locally-arc-connected, cardinality-less-than-c]
conclusion: discrete
status: lean
lean: TopologyByExample.discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_cardinalityLessThanContinuum
---
## Statement

A [locally arc-connected](../properties/locally-arc-connected.md) space of
[cardinality less than continuum](../properties/cardinality-less-than-c.md) is
[discrete](../properties/discrete.md).

## Proof

An arc joining two distinct points would give an injection of $[0,1]$ into the
space, contrary to its cardinality being less than $\mathfrak c$. Consequently,
every arc-connected subset has at most one point. Each point has an open
arc-connected neighbourhood, which must therefore be its singleton. Every
singleton is open, so the space is discrete. $\blacksquare$
