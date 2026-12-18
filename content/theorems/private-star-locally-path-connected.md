---
name: Local path connectedness of private stars
kind: transfer
operator: private-star
rule: iff-all
property: locally-path-connected
status: lean
lean: TopologyByExample.PrivateStar.locallyPathConnected_iff
---
## Statement

The [private star](../operators/private-star.md) is locally path connected
if and only if $X$ is locally path connected.

## Proof

Local path connectedness passes to the open subspace $P(X)$, where
it is [equivalent to local path connectedness of $X$](private-extension-locally-path-connected.md).
Conversely, a basis of path connected neighbourhoods in $P(X)$ remains
one in the star. The least neighbourhood $R$ of $r$ is path connected
by the [paths from $r$ to each $x_1$](private-star-paths.md). $\blacksquare$
