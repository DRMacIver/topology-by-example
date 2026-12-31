---
name: 'Separating compact sets of countable character in countably paracompact spaces'
kind: general
concerns:
  properties: [countably-paracompact, compact, pointwise-countable-type]
status: lean
lean: TopologyByExample.CountablyParacompactSpace.separate_of_outer_character
---
## Statement

In a [countably paracompact](../properties/countably-paracompact.md)
space let $K$ be [compact](../properties/compact.md) with a countable
outer base, as in the definition of
[pointwise countable type](../properties/pointwise-countable-type.md).
Suppose $F$ is closed and each $y\in F$ can be separated from $K$
by disjoint open neighbourhoods. Then $K$ and $F$ have disjoint open
neighbourhoods.

## Proof

For a decreasing open outer base $B_n$ at $K$ put
$A_n=F\cap\overline{B_n}$. These closed sets decrease to the empty
set. Indeed, for each $y\in F$ some open neighbourhood of $y$ misses
an open neighbourhood of $K$ and hence misses some $B_n$.

By [countable paracompactness](countably-paracompact-decreasing-closed-sets.md)
there are decreasing open sets $G_n\supseteq A_n$ with
$\bigcap_n\overline{G_n}=\varnothing$. Compactness gives an $i$
with $K\cap\overline{G_i}=\varnothing$. Choose $n\ge i$ with
$B_n\cap G_i=\varnothing$. Since $G_i$ is open, it also misses
$\overline{B_n}$. But $F\cap\overline{B_n}\subseteq A_i\subseteq G_i$,
so $\overline{B_n}$ misses $F$. $\blacksquare$
