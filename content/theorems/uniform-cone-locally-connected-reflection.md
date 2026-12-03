---
name: Local connectedness of a uniform-height cone passes to its original space
kind: transfer
operator: uniform-cone
clauses:
- [~result.locally-connected, arg1.locally-connected]
status: lean
lean: TopologyByExample.UniformCone.locallyConnectedSpace_of
lean_proof: fun _ ↦ TopologyByExample.UniformCone.locallyConnectedSpace_of
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) over $X$ is [locally connected](../properties/locally-connected.md), then $X$ is locally connected.

## Proof

Let $x \in X$ and let $U \subseteq X$ be an open neighbourhood of $x$. The cylinder $X \times (0, 1]$ is an open subspace of $C_u(X)$ with the product topology, and $U \times (0, 1]$ is an open neighbourhood of $(x, 1)$ in $C_u(X)$. Because $C_u(X)$ is locally connected, there is a connected open neighbourhood $W$ of $(x, 1)$ with $W \subseteq U \times (0, 1]$. The first-coordinate projection $\pi_1 : X \times (0, 1] \to X$ is continuous and open, so $\pi_1(W)$ is a connected open neighbourhood of $x$ contained in $U$. Thus $X$ is locally connected. $\blacksquare$
