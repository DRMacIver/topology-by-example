---
value: true
status: lean
lean: TopologyByExample.OrdinalGrid.compactlyGenerated
---
Let $A$ pull back to a closed set under each continuous map from a
compact Hausdorff space. In particular it is sequentially closed,
by testing with a convergent sequence and its limit. If it meets
a block infinitely, it contains the whole block, since that block
has the [cofinite topology](noetherian.md).

If $A$ contains only finitely many rows and enlarged columns, remove
these and $\infty$ from $A$. The remainder is finite by the
[infinite trace result](results/maximal.md). Thus $A$ is closed.

If $A$ contains infinitely many rows, it meets every enlarged column
infinitely. If it contains infinitely many enlarged columns, it meets
every row infinitely. Hence in either case $A$ contains the entire grid
and all countable ordinals, since every ordinal belongs to an enlarged
column. The [ordinal interval test](sequential.md) forces
$\infty\in A$ as well. $\blacksquare$
