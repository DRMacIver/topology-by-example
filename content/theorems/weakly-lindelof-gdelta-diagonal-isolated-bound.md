---
name: Isolated points in weakly Lindelöf spaces with a Gδ diagonal
kind: general
concerns:
  properties: [weakly-lindelof, gdelta-diagonal, has-isolated-point]
status: lean
lean: TopologyByExample.WeaklyLindelofSpace.isolated_le_continuum
---
## Statement

A [weakly Lindelöf](../properties/weakly-lindelof.md) space with a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md) has at most
$\mathfrak c$ [isolated points](../properties/has-isolated-point.md).

## Proof

Write the diagonal of $X$ as $\bigcap_n W_n$, each $W_n$ open in
$X\times X$. For each $n$ cover $X$ by open sets $U$ with
$U\times U\subseteq W_n$. Such sets cover since every $(x,x)$
has a basic open neighbourhood inside $W_n$. Choose a countable
subfamily with dense union. This union must contain every isolated
point.

For each isolated $x$ choose one member through $x$ of each chosen
subfamily. If $x$ and $y$ give the same sequence of members, then
$(x,y)$ belongs to all $W_n$, so $x=y$. There are at most
$\aleph_0^{\aleph_0}=\mathfrak c$ such sequences. $\blacksquare$
