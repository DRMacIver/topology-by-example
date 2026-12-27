---
name: 'The Baire property of closed subspaces'
order: 13
status: lean
lean: TopologyByExample.JonesGraph.Example.complete_baire
---
## Statement

Every closed subspace of $X$ is a Baire space.

## Proof

Let $Y$ be closed in $X$ and let $Z$ be its closure in the plane.
Then $Y=X\cap Z$. Write countably many open dense subsets of $Y$ as
$Y\cap W_n$ with $W_n$ open in $Z$. Each $W_n$ is dense in $Z$.
Put $G=\bigcap_n W_n$.

Suppose some nonempty open $B\subseteq Z$ has $B\cap G\cap Y=\varnothing$.
The set $B\cap G$ is Borel in the plane and misses $X$. Its
[first projection](small-projection.md) is countable.
For every $t$ in this projection the boundary in $Z$ of the closed
fibre $F_t=Z\cap\pi^{-1}(t)$ is nowhere dense.
Since $Z$ is completely metrizable, the
[Baire theorem](../../../theorems/completely-metrizable-implies-baire.md)
gives a point $z\in B\cap G$ outside all these boundaries.

Then $z$ lies in the interior in $Z$ of $F_{\pi(z)}$. This open set
meets $Y$ in at most one point, by injectivity of $\pi$ on $Y$.
Density and closedness of singletons force the open set to consist
of this one point of $Y$, a contradiction. Thus $G\cap Y$ is dense
in $Y$. $\blacksquare$
