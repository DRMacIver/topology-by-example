---
name: Uncountable real images of K-analytic spaces
kind: general
concerns: {properties: [k-analytic, functionally-countable, compact-sets-countable]}
status: lean
lean: TopologyByExample.CompactlyAnalytic.uncountable_compact_image
---
## Statement

Let $X$ be [K-analytic](../properties/k-analytic.md). If a continuous
function $f\colon X\to\mathbb R$ has uncountable range, some compact
$L\subseteq X$ has $f[L]$ uncountable.

## Proof

Take a compact resolution $(K_u)_{u\in\mathbb N^\mathbb N}$ of $X$.
The set
$$
C=\{(u,t):t\in f[K_u]\}
$$
is closed in $\mathbb N^\mathbb N\times\mathbb R$. Indeed, if
$t\notin f[K_u]$, separate $t$ and $f[K_u]$ by disjoint open sets
$V$ and $U$ respectively. For all $v$ sufficiently close to $u$,
$K_v\subseteq f^{-1}[U]$, so $f[K_v]$ misses $V$.

The second projection of $C$ is uncountable. Use a compatible complete
metric on the product. In any closed piece with uncountable second
projection, choose two disjoint closed intervals each
meeting that projection in an uncountable set. Indeed, the union of
the rational intervals meeting the projection in only countably many
points misses uncountably many of its points. Choose two of them
and use disjoint closed intervals about them.
Above each interval choose a closed subpiece of arbitrarily small
diameter still having uncountable projection, using a countable
cover by small closed balls.

Iterating with diameters tending to zero gives a continuous map of
Cantor space into $C$. Each branch determines its unique limit point
by completeness, and different branches have different second
coordinates. Thus the compact image $D$ has uncountable second
projection.

Put $P=\pi_1[D]$ and $L=\bigcup_{u\in P}K_u$. The set $L$ is
compact. Given an open cover, cover each $K_u$ with finitely many
members. These also cover $K_v$ for $v$ in a neighbourhood of $u$,
so finitely many such choices suffice by compactness of $P$.
Now $f[L]$ contains $\pi_2[D]$. $\blacksquare$
