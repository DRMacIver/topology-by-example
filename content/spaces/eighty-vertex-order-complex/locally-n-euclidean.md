---
value: true
status: lean
lean: TopologyByExample.FinitePoset.SmallOrders.Seifert.fixed
---
For a vertex $p$ consider the open set $t_p>0$. Its link graph has
as vertices the other elements comparable to $p$, with two joined
when they are comparable. For any graph $G$ let $C(G)$ consist of
the nonnegative real weights on its vertices whose positive support
is a clique. The zero vector is allowed.

The open set is homeomorphic to $C(G)$ for this link graph. Divide
every other coordinate by $t_p$ and drop $p$ and the entries
incomparable to it. The inverse inserts a $1$ at $p$, puts $0$
at the incomparable vertices and divides by the new sum.

Here is a reduction of the graphs that preserves these cones. Suppose
$v$ has four neighbours, including two nonadjacent vertices $x,y$.
Require that the common neighbours of $x,y$ be precisely $v$ and
the other two neighbours of $v$. Delete $v$ and add the edge $xy$.
To map to the new cone add the weight at $v$ to the weights at
both $x$ and $y$, then forget $v$. Conversely, take the minimum of
the two weights as the weight at $v$ and subtract it from both.
The common-neighbour condition ensures that both operations preserve
clique support. They are continuous inverses since the original
weights at $x,y$ had minimum zero.

It suffices to treat the first vertex in each
[cycle](index.md). At each step take the lexicographically first
eligible triple $(v,x,y)$ with $x<y$. The following counts give
the reductions to six vertices.

| $p$ | 0 | 5 | 10 | 11 | 12 | 25 | 30 | 35 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Steps | 22 | 24 | 4 | 6 | 6 | 4 | 2 | 8 |

| $p$ | 40 | 45 | 50 | 55 | 60 | 65 | 70 | 75 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Steps | 4 | 4 | 4 | 6 | 6 | 6 | 20 | 26 |

In each case every remaining vertex has degree four, so the
missing edges form three disjoint pairs. Taking the difference of
the weights in each pair identifies the final cone with $\mathbb R^3$.
The inverse takes positive and negative parts. These open sets
cover $M$. $\blacksquare$
