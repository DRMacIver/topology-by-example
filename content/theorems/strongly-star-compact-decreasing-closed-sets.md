---
name: Decreasing closed sets with infinite images
kind: general
concerns: {properties: [strongly-star-compact, t2]}
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.nonempty_iInter_of_infinite_images
---
## Statement

Let $f:X\to Y$ be continuous, with $X$
[strongly star-compact](../properties/strongly-star-compact.md)
and $Y$ [Hausdorff](../properties/t2.md). If $F_0\supseteq F_1\supseteq\cdots$
are closed subsets of $X$ and each $f(F_n)$ is infinite, then
$\bigcap_n F_n$ is nonempty.

## Proof

Choose $x_n\in F_n$ successively with $f(x_n)$ different from
$f(x_0),\ldots,f(x_{n-1})$. This is possible since $f(F_n)$ is infinite.
The sequence $(x_n)$ has
[a cluster point](strongly-star-compact-sequence-cluster-points.md).
Every $F_n$ is closed and contains a tail of the sequence, so it
contains this cluster point. $\blacksquare$
