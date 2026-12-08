---
name: A connected T₁ space with an isolated point has at most one point
kind: implication
hypotheses: [connected, t1, has-isolated-point]
conclusion: subsingleton
status: lean
lean: TopologyByExample.PolishSpaces.connected_t1_hasIsolatedPoint_subsingleton
---
## Statement

Every [connected](../properties/connected.md) [$T_1$](../properties/t1.md) space that
[has an isolated point](../properties/has-isolated-point.md) has
[at most one point](../properties/subsingleton.md).

## Proof

Let $x \in X$ be an isolated point. Then $\{x\}$ is open by definition and closed because $X$ is
$T_1$. Since $\{x\}$ is nonempty and clopen in a connected space, $\{x\} = X$, so $X$ has at most
one point. $\blacksquare$
