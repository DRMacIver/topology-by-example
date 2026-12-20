---
value: true
status: lean
lean: TopologyByExample.FortissimoProduct.strategic
---
On the first turn choose a member containing $(p,q)$. It contains
a rectangle $V\times W$ about that point. The complement of the
rectangle is a union of countably many rows and columns, since
$X\setminus V$ and $Y\setminus W$ are countable.

Assign each of these rows and columns its own infinite subsequence
of the remaining turns. On the first turn assigned to a row at $x$,
choose a member containing $(x,q)$. It misses at most countably many
points of that row, since its intersection with the row is a
neighbourhood of the extra point in a copy of $Y$. Target those
remaining points one by one on the later turns assigned to this row.
In a column at $y$, start with $(p,y)$ and then target the points
left in that column in the same way.

Choose arbitrarily on any unused turns. Fix all choices of rectangles,
enumerations, assignments and cover members in advance for each possible
history. Each turn then uses only the covers presented so far, and every
point is covered. $\blacksquare$
