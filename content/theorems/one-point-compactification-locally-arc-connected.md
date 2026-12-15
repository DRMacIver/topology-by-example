---
name: If a one-point compactification is locally arc connected, so is the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.locally-arc-connected, arg1.locally-arc-connected]
status: lean
lean: TopologyByExample.CoreOnePointTransfers.locallyInjectivelyPathConnectedSpace_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.CoreOnePointTransfers.locallyInjectivelyPathConnectedSpace_of_onePoint"
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) $X^*$ is
[locally arc connected](../properties/locally-arc-connected.md), then so is $X$.

## Proof

Let $x \in X$ and let $U$ be an open neighbourhood of $x$ in $X$. Since $X$ is an open subspace
of $X^*$, the set $U$ is also an open neighbourhood of $x$ in $X^*$. By local arc connectedness
of $X^*$, there is an arc-connected open neighbourhood $V$ of $x$ in $X^*$ with $V \subseteq U$.
Because $V \subseteq U \subseteq X$ and $X$ is open in $X^*$, the subspace $V$ is open in $X$ and
carries the same subspace topology in $X$ as in $X^*$, so it is an arc-connected open
neighbourhood of $x$ in $X$ contained in $U$. $\blacksquare$
