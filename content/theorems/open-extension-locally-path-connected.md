---
name: An open extension is locally path connected iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: locally-path-connected
status: lean
lean: TopologyByExample.OpenExtension.locallyPathConnectedSpace_iff
---
## Statement

$X^{\triangledown}$ is [locally path connected](../properties/locally-path-connected.md) if and only if $X$ is locally path connected.

## Proof

*If $X$ is locally path connected.* The only neighbourhood of $p$ is $X^{\triangledown}$, which is [path connected](open-extension-path-connected.md). Let $x \in X$ and $W$ a neighbourhood of $x$ in $X^{\triangledown}$. Then $W \cap X$ is a neighbourhood of $x$ in $X$, so it contains a path connected neighbourhood $V$ of $x$ in $X$; this set is a path connected neighbourhood of $x$ in $X^{\triangledown}$, since $X$ is an open subspace.

*If $X^{\triangledown}$ is locally path connected.* By the theorem that [$X$ is an open subspace of $X^{\triangledown}$](open-extension-open-subspace.md), $X$ is an open subspace of a locally path connected space. A neighbourhood of $x$ in $X$ is a neighbourhood in $X^{\triangledown}$ contained in $X$, so it contains a path connected neighbourhood of $x$, and so $X$ is locally path connected. $\blacksquare$
