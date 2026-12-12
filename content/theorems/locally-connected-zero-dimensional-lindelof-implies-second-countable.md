---
name: Locally connected zero-dimensional Lindelöf spaces are second countable
kind: implication
hypotheses: [locally-connected, zero-dimensional, lindelof]
conclusion: second-countable
status: lean
lean: TopologyByExample.HarvestedImplications.secondCountable_of_locallyConnected_zeroDimensional_lindelof
---
## Statement

Every [locally connected](../properties/locally-connected.md),
[zero-dimensional](../properties/zero-dimensional.md),
[Lindelöf](../properties/lindelof.md) space is
[second countable](../properties/second-countable.md).

## Proof

The connected components form an open cover by local connectedness.
Each is needed, since they are pairwise disjoint, so the Lindelöf property
makes this cover countable. It is a base because each open neighbourhood
of a point contains a clopen neighbourhood, which
[contains the whole component](preconnected-subset-clopen.md). $\blacksquare$
