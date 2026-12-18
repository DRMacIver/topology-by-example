---
name: Closed discrete families near an apex
order: 4
status: lean
lean: TopologyByExample.SequentialBridgeTree.exists_family
---
## Statement

Let $U$ be a neighbourhood of an apex. There is an injective map $c$ from the
set $X$ of vertices into $U$ whose image contains at most one child of each
vertex.

## Proof

By the [description of neighbourhoods of apexes](apex-neighbourhoods.md) choose,
for each vertex $w$, a child $c(w)\in U$ of $w$. A non-apex vertex is a child of
exactly one vertex. So if $c(v)=c(w)$ then $v=w$, and $c$ is injective. If a
child of $w$ lies in the image, say it equals $c(v)$, then it is a child of both
$v$ and $w$, so $v=w$. Hence the only child of $w$ in the image is $c(w)$.
$\blacksquare$

By the result on [sets with at most one child of each vertex](one-child-sets.md),
the image of $c$ is closed and discrete. It is infinite, since $c$ is injective and
$X$ contains infinitely many apexes.
