---
name: An open extension is locally connected iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: locally-connected
status: lean
lean: TopologyByExample.OpenExtension.locallyConnectedSpace_iff
---
## Statement

$X^{\triangledown}$ is [locally connected](../properties/locally-connected.md) if and only if $X$ is locally connected.

## Proof

*If $X$ is locally connected.* The only neighbourhood of $p$ is $X^{\triangledown}$, which is [connected](open-extension-connected.md). Let $x \in X$ and $W$ a neighbourhood of $x$ in $X^{\triangledown}$. Then $W \cap X$ is a neighbourhood of $x$ in $X$, so it contains a connected open neighbourhood $V$ of $x$ in $X$; this set is open and connected in $X^{\triangledown}$, since $X$ is an open subspace.

*If $X^{\triangledown}$ is locally connected.* By the theorem that [$X$ is an open subspace of $X^{\triangledown}$](open-extension-open-subspace.md), $X$ is an open subspace of a locally connected space, so it is locally connected: a neighbourhood of $x$ in $X$ is a neighbourhood in $X^{\triangledown}$ contained in $X$, and contains a connected open neighbourhood. $\blacksquare$
