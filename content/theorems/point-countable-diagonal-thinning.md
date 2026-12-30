---
name: Thinning pairs with a point-countable cover
kind: general
concerns: {properties: [t1, small-diagonal, meta-lindelof]}
status: lean
lean: TopologyByExample.LabelledCylinders.thin_square
---
## Statement

Let $S$ be an uncountable set of pairs of distinct points of a
[$T_1$](../properties/t1.md) space $X$. Suppose a
[point-countable](../properties/meta-lindelof.md) open cover
$\mathcal U$ of $X$ satisfies
$$
S\cap(U\times U)\text{ is countable for each }U\in\mathcal U.
$$
Then $S$ has an uncountable subset whose closure misses the diagonal.

## Proof

By Zorn's lemma take $T\subseteq S$ maximal subject to containing at most
one pair in each $U\times U$. Unions of chains preserve this condition
since any two pairs in the union occur together in some chain member.

Each $p\in T$ belongs to at most countably many squares $U\times U$,
by point-countability at its first coordinate. Those squares together
contain at most countably many pairs from $S$. If $T$ were countable
there would be a pair in $S$ outside $T$ and outside every square
meeting $T$. Adding it would contradict maximality.

Finally each diagonal point belongs to an open square $U\times U$
meeting $T$ in at most one point. Such a point of $T$ can be deleted
from the square, since singletons in the product are closed.
This leaves an open neighbourhood of the diagonal point missing $T$.
$\blacksquare$
