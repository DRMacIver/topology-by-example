---
name: 'Local path connectedness from open path components in a generalized ordered space'
kind: implication
hypotheses: [go-space, open-path-components]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.locallyPathConnected_of_openPathComponents
---
## Statement

A [generalized ordered space](../properties/go-space.md) with
[open path components](../properties/open-path-components.md) is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Each path component inherits convex neighbourhood bases in the
restricted order. It is connected, so it is
[linearly orderable](go-space-connected-implies-linearly-orderable.md).
A path connected ordered space is
[locally path connected](linearly-orderable-path-connected-implies-locally-path-connected.md).
Since the path component is open, a base of path connected
neighbourhoods there is also a base in the whole space. $\blacksquare$
