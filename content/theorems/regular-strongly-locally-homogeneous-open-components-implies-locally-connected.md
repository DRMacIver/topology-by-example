---
name: Regular strongly locally homogeneous spaces with open components are locally connected
kind: implication
hypotheses: [regular, strongly-locally-homogeneous, open-components]
conclusion: locally-connected
status: lean
lean: TopologyByExample.StronglyLocallyHomogeneousSpace.locallyConnected
---
## Statement

Every [regular](../properties/regular.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space with [open components](../properties/open-components.md)
is [locally connected](../properties/locally-connected.md).

## Proof

Let $U$ be an open neighbourhood of $x$. The component of $x$ in $U$ is
[a neighbourhood of $x$ relative to its component in the whole space](regular-slh-relative-component-neighbourhood.md).
Since the latter component is open, the former is a neighbourhood of $x$
in the whole space. Thus every point has a
[basis of connected neighbourhoods](../properties/locally-connected.md). $\blacksquare$
