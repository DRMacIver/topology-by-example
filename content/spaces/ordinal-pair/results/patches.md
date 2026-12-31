---
name: Converging sets lie almost inside the union of an order neighbourhood and a label neighbourhood
status: lean
lean: TopologyByExample.OrdinalPair.absorbs
---
## Statement

Suppose $S$ converges to the countable ordinal $a$, in the sense
that each neighbourhood of $a$ misses only finitely many members
of $S$. If $U$ is a neighbourhood of $a$ in $\Omega$ and $V$ a
neighbourhood of $j(a)$ in Cantor space, then
$S\setminus(U\cup j^{-1}[V])$ is finite.

## Proof

Otherwise there is an infinite set of ordinals in the difference.
Choose a sequence of distinct such ordinals. It is bounded, so
pass to a subsequence converging in the order topology, then to
a further subsequence whose labels converge in Cantor space.

Adjoin the ordinal limit and the inverse image of the label limit
if that label occurs in $j[\Omega]$. This adds at most two points.
The result is compact in the order topology, and its labels form
a relatively closed set since both sequences have their limits
included whenever these belong to the respective spaces.
It is therefore [closed](../index.md).

The ordinal limit differs from $a$ since the terms avoid $U$.
Likewise the label limit differs from $j(a)$. Thus this closed set
misses $a$ and contains infinitely many points of $S$, a contradiction.
$\blacksquare$
