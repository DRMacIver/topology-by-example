---
name: Locally connected Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~arg1.t1, ~result.locally-connected, arg1.discrete]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.discreteTopology_of_locallyConnectedSpace
lean_proof: "fun h k ↦ by let := h; let := k; exact TopologyByExample.AlexandroffDuplicate.discreteTopology_of_locallyConnectedSpace"
---
## Statement

Let $X$ be a [T₁](../properties/t1.md) space. If its [Alexandroff duplicate](../operators/alexandroff-duplicate.md)
is [locally connected](../properties/locally-connected.md), then $X$ is
[discrete](../properties/discrete.md).

## Proof

Write $i(x)$ and $o(x)$ for the inner and outer points of the duplicate over $x\in X$, and $p$ for the projection
onto $X$. Let $x\in X$ and let $W$ be a connected neighbourhood of $i(x)$. Each set $\{o(y)\}$ is both open and
closed, so a connected set containing $o(y)$ contains no other point. As $i(x)\in W$, the set $W$ contains no
outer point. Since $X$ is T₁, there is an open neighbourhood $G$ of $x$ with
$p^{-1}(G)\setminus\{o(x)\}\subseteq W$. If $y\in G$ and $y\neq x$, then $o(y)\in W$, which is impossible. So
$G=\{x\}$, and $x$ is an isolated point of $X$. $\blacksquare$
