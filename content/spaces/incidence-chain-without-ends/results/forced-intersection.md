---
name: Finite covers with forced intersection
order: 1
status: lean
lean: TopologyByExample.CutChain.forced
---
## Statement

For every $m\ge 1$ the [incidence chain without its ends](../index.md)
has an open cover $(U_i)_{i<m}$ such that every open shrinking
$(V_i)_{i<m}$ still covering the space has nonempty total intersection.

## Proof

Choose distinct vertices $x_{i,r}$ of height zero, indexed by
$i<m$ and $r\in\mathbb R$. There is room since
$\lvert\mathbb R^2\rvert=\lvert\mathbb R\rvert$. Let $U_i$ omit
just the marked vertices $x_{j,r}$ with $j\ne i$. These sets are
open since the row of vertices at height zero is
[closed and discrete](../../incidence-chain/sigma-locally-finite-k-network.md).

In any open shrinking that covers the space, $V_i$ must contain
$x_{i,r}$ for every $r$. Choose there a basic neighbourhood inside
$V_i$ with finite forbidden set $F_{i,r}$. For each $r$ collect all
$s\ne r$ such that $x_{j,s}\in F_{i,r}$ for some $i,j$. This is a
finite set. Choose distinct $r_i$ from an
[uncountable free set](../../../theorems/uncountable-free-set.md)
for this assignment. No $x_{j,r_j}$ belongs to $F_{i,r_i}$.
For $j=i$ this holds by the definition of a basic neighbourhood.

Take a leaf of height zero supported on the $m$ vertices $x_{i,r_i}$,
of depth at least the largest of their chosen thresholds. Use a
constant tag outside the union of their countable forbidden tag sets.
This leaf belongs to every $V_i$. $\blacksquare$
