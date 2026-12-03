---
name: Local connectedness of a lexicographic cone passes to its original space
kind: transfer
operator: pathless-cone
clauses:
  - [~result.locally-connected, arg1.locally-connected]
lean: TopologyByExample.PathlessCone.locallyConnectedSpace_of
lean_proof: fun h ↦ by let := h; exact TopologyByExample.PathlessCone.locallyConnectedSpace_of
status: lean
---
## Statement

If the [uniform cone with lexicographic height](../operators/pathless-cone.md)
over $X$ is [locally connected](../properties/locally-connected.md), then $X$ is
locally connected.

## Proof

The positive cylinder $X \times (K \setminus \{0_K\})$ is open in $C_K(X)$, so
it inherits local connectedness. Because $K \setminus \{0_K\}$ is nonempty
(it contains $1_K$), the projection $\pi : X \times (K \setminus \{0_K\}) \to X$
is continuous, open, and surjective. Given $x \in X$ and an open neighbourhood
$U$ of $x$, choose a connected open neighbourhood $V$ of $(x, 1_K)$ in the
cylinder with $V \subseteq \pi^{-1}(U)$. Then $\pi(V)$ is a connected open
neighbourhood of $x$ contained in $U$. Thus $X$ is locally connected.
$\blacksquare$
