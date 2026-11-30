---
name: Connected, zero-dimensional spaces are indiscrete
kind: implication
hypotheses: [connected, zero-dimensional]
conclusion: indiscrete
status: lean
lean: TopologyByExample.indiscreteTopology_of_preconnectedSpace
---
## Statement

Every [connected](../properties/connected.md),
[zero-dimensional](../properties/zero-dimensional.md) space is
[indiscrete](../properties/indiscrete.md).

## Proof

Let $X$ be connected and zero-dimensional, and let $W$ be a nonempty open set,
containing a point $x$. Some set $U$ that is both open and closed satisfies
$x \in U \subseteq W$. Since $X$ is connected, its only open and closed sets are
$\emptyset$ and $X$ (an equivalent form of
[connectedness](../properties/connected.md)), and $U$ is not empty, so $U = X$
and $W = X$. So the only open sets are $\emptyset$ and $X$. $\blacksquare$
