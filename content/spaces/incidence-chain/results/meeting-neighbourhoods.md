---
name: Neighbourhoods of a sequence of vertices
order: 1
status: lean
lean: TopologyByExample.IncidenceChain.intersects
---
## Statement

Fix an integer $i$. For each $n\in\mathbb N$ choose an open neighbourhood
$W_n$ of the vertex $x_n=(i,n)$. Outside a countable set of vertices
$y$ of heights $i-1,i,i+1$, every neighbourhood of $y$ meets all but
finitely many of the $W_n$.

## Proof

Choose a basic neighbourhood inside each $W_n$ and let $F_n$ be
its finite set of forbidden vertices. Exclude the countably many $x_n$
and all members of the sets $F_n$.

Given a remaining vertex $y$ at one of the three heights and a basic
neighbourhood of $y$, its finite forbidden set omits $x_n$ for all
large $n$. For each such $n$ use a leaf of height $i$ and support
$\{x_n,y\}$. Take its depth above both thresholds and choose the
two tags independently outside the respective countable forbidden sets.
This leaf belongs to both neighbourhoods. $\blacksquare$
