---
name: If a one-point compactification is locally connected, so is the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.locally-connected, arg1.locally-connected]
status: lean
lean: TopologyByExample.locallyConnectedSpace_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.locallyConnectedSpace_of_onePoint"
---
## Statement

If $X^*$ is [locally connected](../properties/locally-connected.md), then so is
$X$.

## Proof

The space $X$ is an open subspace of $X^*$. Let $x \in X$ and let $N \subseteq X$
be a neighbourhood of $x$ in $X$. Since $X$ is open in $X^*$, $N$ is a
neighbourhood of $x$ in $X^*$, so it contains a set $U \ni x$ that is open and
connected in $X^*$. Then $U \subseteq N \subseteq X$, so $U$ is open in $X$, and it
is connected in its subspace topology, which is the same in $X$ and in $X^*$.
$\blacksquare$
