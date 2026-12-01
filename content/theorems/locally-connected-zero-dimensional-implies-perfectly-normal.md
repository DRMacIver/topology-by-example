---
name: Locally connected zero-dimensional spaces are perfectly normal
kind: implication
hypotheses: [locally-connected, zero-dimensional]
conclusion: perfectly-normal
status: lean
lean: TopologyByExample.perfectlyNormalSpace_of_locallyConnected_zeroDimensional
---
## Statement

Every [locally connected](../properties/locally-connected.md),
[zero-dimensional](../properties/zero-dimensional.md) space is
[perfectly normal](../properties/perfectly-normal.md).

## Proof

In a zero-dimensional space, the connected component of a point lies in every
open set containing that point: choose a clopen neighbourhood inside the open
set, [which the component cannot cross](preconnected-subset-clopen.md). Thus every open set is a union of
connected components. In a locally connected space [the components are open](../properties/locally-connected.md),
so the complement of any such union is open as well.

Every closed set is therefore open. Disjoint closed sets themselves provide
disjoint open neighbourhoods, and each closed set is a $G_\delta$, being the
intersection of the constant sequence consisting of that open set.
This proves perfect normality. $\blacksquare$
