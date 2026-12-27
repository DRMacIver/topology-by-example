---
name: Compact subspaces with a countable k-network and compact initial segments
kind: general
concerns: {properties: [compact, countable-k-network, t1, countable]}
status: lean
lean: TopologyByExample.HasClosedInitialSegments.countable_compact
---
## Statement

Let $X$ be [T₁](../properties/t1.md) and $r:X\to L$ an injection
into a linearly ordered set. Suppose $F\cap\{x:r(x)<a\}$ is closed
for every proper closed $F\subset X$ and every $a\in L$.

Every [compact](../properties/compact.md) subspace $K\subseteq X$
with a [countable k-network](../properties/countable-k-network.md)
is countable.

## Proof

For each $x\in K$ the [compact initial segment](compact-initial-segments.md)
$K\cap\{z:r(z)<r(x)\}$ lies in the relatively open set
$K\setminus\{x\}$. Choose a finite union $U_x$ of members of the
k-network covering this segment and missing $x$. If $r(y)<r(x)$ for
$y\in K$, then $y\in U_x$ and $y\notin U_y$. Thus $x\mapsto U_x$
is injective. Only countably many finite unions are available.
$\blacksquare$
