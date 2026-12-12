---
name: Locally connected zero-dimensional separable spaces are second countable
kind: implication
hypotheses: [locally-connected, zero-dimensional, separable]
conclusion: second-countable
status: lean
lean: TopologyByExample.HarvestedImplications.secondCountable_of_locallyConnected_zeroDimensional_separable
---
## Statement

Every [locally connected](../properties/locally-connected.md),
[zero-dimensional](../properties/zero-dimensional.md),
[separable](../properties/separable.md) space is
[second countable](../properties/second-countable.md).

## Proof

The connected components are open by local connectedness. Each open neighbourhood
of a point contains a clopen neighbourhood, which
[contains the whole component](preconnected-subset-clopen.md).
Thus the components form a base. They are pairwise disjoint and each meets
a fixed countable dense set, so there are at most countably many. $\blacksquare$
