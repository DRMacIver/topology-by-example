---
name: Countably compact images of closed sets
kind: general
concerns: {properties: [strongly-star-compact, t2, countably-compact]}
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.isCountablyCompact_image_of_isClosed
---
## Statement

Let $f:X\to Y$ be continuous, with $X$
[strongly star-compact](../properties/strongly-star-compact.md)
and $Y$ [Hausdorff](../properties/t2.md). For every closed $F\subseteq X$,
the image $f(F)$ is [countably compact](../properties/countably-compact.md).

## Proof

Consider a sequence $(y_n)$ in $f(F)$. If it takes only finitely many
values then some value occurs infinitely often and is a cluster point.
Otherwise choose $x_n\in F$ with $f(x_n)=y_n$. The sequence $(x_n)$ has
[a cluster point](strongly-star-compact-sequence-cluster-points.md) $z$
in $X$, which belongs to $F$ since $F$ is closed. By continuity,
$f(z)$ is a cluster point of $(y_n)$ in $f(F)$. $\blacksquare$
