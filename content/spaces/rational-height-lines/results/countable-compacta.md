---
name: Compact subsets are countable
status: lean
lean: TopologyByExample.HeightLines.compact_countable
order: 1
---
## Statement

Every compact subset of the space of rational height lines is countable.

## Proof

Let $K$ be compact. We rule out an uncountable fibre of height on $K$
by studying the supremum of the heights of all such fibres.

*Which branches can $K$ meet infinitely?* Each branch is closed,
since a point off it has a basic neighbourhood deleting it.
If $K$ meets $B(t,i)$ infinitely, it must meet $U(t,i)$. Otherwise
$K\cap B(t,i)$ would be an infinite compact subspace of the discrete
lower side. Indeed, a branch deletion can spare any single lower point.
In particular, $K$ has a point with label $i$ strictly above $t$.

*The last possible cut.* Suppose $K$ were uncountable. It has only
countably many heights, so the set $R$ of heights with uncountable
fibres is nonempty. The heights are bounded since the open rays cover
$K$. Put $t=\sup R$. Above $t$ there are only countably many points
of $K$. Consequently only countably many branches at $t$ meet $K$
infinitely. Their union $D$ is countable.

*Approaching the cut.* For each $n$ choose
$r_n\in R$ with $t-1/(n+1)<r_n\le t$. From the fibre of $K$ at
$r_n$ choose a point outside $D$ distinct from those already chosen.
All these heights are positive, since the origin alone has height
zero. The resulting set approaches $t$ and so [meets some branch at
$t$ infinitely](../index.md). That branch must be part of $D$, a
contradiction. $\blacksquare$
