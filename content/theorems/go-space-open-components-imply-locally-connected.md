---
name: 'Local connectedness from open components in a generalized ordered space'
kind: implication
hypotheses: [go-space, open-components]
conclusion: locally-connected
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.locallyConnected_of_openComponents
---
## Statement

A [generalized ordered space](../properties/go-space.md) with
[open components](../properties/open-components.md) is
[locally connected](../properties/locally-connected.md).

## Proof

Fix a point $x$ and let $C$ be its component. Intersecting convex
neighbourhoods with $C$ shows that $C$ is a generalized ordered
space. Since it is connected, it is
[linearly orderable](go-space-connected-implies-linearly-orderable.md)
and hence [locally connected](linearly-orderable-connected-implies-locally-connected.md).
The connected open neighbourhoods of $x$ in $C$ are open in the
whole space and form a neighbourhood base there. $\blacksquare$
