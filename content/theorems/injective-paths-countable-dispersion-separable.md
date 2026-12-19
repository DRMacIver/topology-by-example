---
name: Separability from a countable dispersion set and injective paths
kind: implication
hypotheses: [injectively-path-connected, has-countable-dispersion-set]
conclusion: separable
status: lean
lean: TopologyByExample.InjectivelyPathConnectedSpace.separable_of_countableDispersion
---
## Statement

An [injectively path connected](../properties/injectively-path-connected.md)
space with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [separable](../properties/separable.md).

## Proof

If the space has at most one point, it is countable. Otherwise the
given countable dispersion set is [dense](dispersion-dense-injective-paths.md). $\blacksquare$
