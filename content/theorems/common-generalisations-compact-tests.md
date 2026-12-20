---
name: Common generalisations along maps from compact regular spaces
kind: general
concerns:
  properties: [coherent, well-filtered, compact, regular]
status: lean
lean: TopologyByExample.isClosed_common_generalisation
---
## Statement

Let $X$ be [coherent](../properties/coherent.md) and
[well-filtered](../properties/well-filtered.md). If $f,g:K\to X$
are continuous and $K$ is [compact](../properties/compact.md)
and [regular](../properties/regular.md), the set of $t\in K$ for
which $f(t)$ and $g(t)$ are specialisations of a common point is closed.

## Proof

Suppose $t$ lies in the closure of this set. For each closed
neighbourhood $N$ of $t$, intersect the saturations of $f(N)$ and
$g(N)$. This intersection is nonempty, since $N$ contains a point
where the two values have a common generalisation. It is compact by
coherence, since saturation preserves compactness, and is saturated.

These intersections form a filtered family, so well-filteredness
applied to the empty open set gives a point $z$ in all of them.
Every open neighbourhood of $f(t)$ contains $f(N)$ for some such
$N$, by continuity and regularity, and hence contains $z$.
The same holds for $g(t)$, so $z$ is the required common generalisation. $\blacksquare$
