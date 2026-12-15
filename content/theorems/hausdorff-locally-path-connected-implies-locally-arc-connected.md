---
name: Hausdorff locally path connected spaces are locally arc connected
kind: implication
hypotheses: [t2, locally-path-connected]
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
---
## Statement

Every [Hausdorff](../properties/t2.md),
[locally path connected](../properties/locally-path-connected.md) space is
[locally arc connected](../properties/locally-arc-connected.md).

## Proof

Given a point $x \in X$ and an open neighbourhood $U$ of $x$, let $C$ be the
path component of $x$ in $U$. Because $X$ is locally path connected, every
point of $C$ has a path-connected open neighbourhood inside $U$, which must lie
in $C$; thus $C$ is open and path connected. As a subspace of a Hausdorff
space, $C$ is Hausdorff, hence
[arc connected](hausdorff-path-connected-implies-arc-connected.md). These path
components form a neighbourhood base of arc-connected open sets at $x$.
$\blacksquare$
