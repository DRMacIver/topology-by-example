---
name: Infinite traces off the endpoint
status: lean
lean: TopologyByExample.OrdinalGrid.maximal
---
## Statement

Every infinite set missing $\infty$ meets some subbasic closed set
missing $\infty$ in infinitely many points.

## Proof

If the set contains infinitely many grid points, test these against
the rows and columns. If all traces are finite, the grid part is
countably infinite, since there are only countably many rows.
Maximality of $\mathcal B$ then gives an infinite intersection with
one of its members, hence with the corresponding enlarged column.

Otherwise take an injective sequence of ordinals from the set. It is
bounded below $\omega_1$. Since the corresponding closed initial interval
is compact and first countable, a subsequence converges to an ordinal
$a$. Pass to a further subsequence so that the labels converge to
$b\in 2^{\mathbb N}$. Adjoin $a$ and, if it exists, $j^{-1}(b)$ to the
range of the final subsequence. The result is compact in the order
topology and closed in the topology induced by $j$. Maximality of
$\mathcal A$ gives an infinite intersection with one of its members.
At most two points of this intersection were added. Again an enlarged
column works. $\blacksquare$
