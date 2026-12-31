---
name: 'Disjoint open sets in a Boolean product are separated by few coordinates'
kind: general
concerns: {properties: [countable-chain-condition]}
status: lean
lean: TopologyByExample.StarUltrafilters.open_support
---
## Statement

Let $K$ be a topological space, $J$ a set, $2=\{0,1\}$ the discrete
space and $Z=K\times 2^J$. Let $\theta$ be an infinite cardinal with
$|K|\le\theta$. For each open $U\subseteq Z$ there is
$F\subseteq J$ of size at most $\theta$ such that the projections of
$U$ and $V$ onto $K\times 2^F$ are disjoint for **every** open $V$
disjoint from $U$.

## Proof

Choose a maximal pairwise disjoint family of nonempty open boxes
inside $U$, each restricting only finitely many bits. Their union is
dense in $U$ by maximality. There are at most $\theta$ boxes. Indeed, each box meets a slice over
a point of $K$, and each slice over a point of $K$ is a Boolean cube, so meets at most
countably many boxes by the [countable chain condition](../properties/countable-chain-condition.md).

Use the union $F$ of all their finite coordinate sets. The saturation of
$V$ under the projection is open. If it met $U$, it would meet one
of the boxes. Each box is saturated, so $V$ itself would meet that box,
a contradiction. $\blacksquare$
