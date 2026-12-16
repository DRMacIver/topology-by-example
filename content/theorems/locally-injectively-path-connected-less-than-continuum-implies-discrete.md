---
name: Locally injectively path connected spaces smaller than continuum are discrete
kind: implication
hypotheses: [locally-injectively-path-connected, cardinality-less-than-c]
conclusion: discrete
status: lean
lean: TopologyByExample.discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_cardinalityLessThanContinuum
---
## Statement

A [locally injectively path connected](../properties/locally-injectively-path-connected.md) space of
[cardinality less than continuum](../properties/cardinality-less-than-c.md) is
[discrete](../properties/discrete.md).

## Proof

An injective path joining two distinct points would give an injection of $[0,1]$ into the
space, contrary to its cardinality being less than $\mathfrak c$. Consequently,
every injectively path connected subset has at most one point. Each point has an open
injectively path connected neighbourhood, which must therefore be its singleton. Every
singleton is open, so the space is discrete. $\blacksquare$
