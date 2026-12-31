---
value: true
status: lean
lean: TopologyByExample.FinitePoset.SmallOrders.Seifert.torsionFree
---
Orient the simplices by increasing vertex labels. For the integral
boundary $\partial_k$ use one column per chain of length $k+1$ and
one row per chain of length $k$, ordered lexicographically within
each list. Omitting the entry at position $j$, starting at zero,
contributes $(-1)^j$ to the corresponding row.

The following elimination uses only unit pivots. Choose the first row
containing $1$ or $-1$, then the first such entry in that row.
Clear its column by subtracting multiples of the pivot row. Clear
the rest of the pivot row by column operations and delete the pivot
row and column. Repeat on the remaining rows and columns in order.
For the [given order](index.md) the counts are as follows.

| Boundary | Rows | Columns | Unit pivots | Nonzero entries left |
| --- | ---: | ---: | ---: | ---: |
| $\partial_1$ | 80 | 620 | 79 | 0 |
| $\partial_2$ | 620 | 1080 | 541 | 0 |
| $\partial_3$ | 1080 | 540 | 539 | 0 |

Thus each boundary has free cokernel. The homology in degree $k$
embeds in the cokernel of $\partial_{k+1}$ and is therefore free
abelian. Subtracting the ranks of the two adjacent boundaries
from the number of $k$-simplices gives ranks $1,0,0,1$ in degrees
zero through three. There are no higher simplices. $\blacksquare$
