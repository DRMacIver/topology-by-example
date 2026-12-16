---
name: A common point for neighbourhoods of the row origins
order: 1
status: lean
lean: TopologyByExample.SymmetricRows.common
---
## Statement

In the [space of symmetric rows](../index.md), if each $V_i$ is an open
set containing $a_i$, then some $c_f$ belongs to every $V_i$.

## Proof

For each $i$, openness at $a_i$ gives a $k_i$ with $b_{i,k_i}\in V_i$.
Now choose a level $l_i$ at which every neighbour of $b_{i,k_i}$ belongs
to $V_i$. Put $f(i)=(k_i,l_i)$. Then $c_f$ is just such a neighbour for
each $i$. $\blacksquare$
