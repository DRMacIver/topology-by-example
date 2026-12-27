---
property: k-lindelof
value: false
status: lean
lean: TopologyByExample.IdealPoint.Ranked.mixed_not_k
lean_proof: 'TopologyByExample.IdealPoint.Ranked.mixed_not_k k'
---
In $X_1$ each [row](../results/row-compacta.md) is closed.
Every point omits some private tag $q(\alpha,i)$ of the row,
and specifying zero there excludes every entry from position
$i$ on. The remaining entries form a finite set.

The row complements form a $k$-cover. Every compact set misses
some row, and no countable subfamily works because a compact set
can meet all the corresponding rows. In $X_0$ pull this cover
back by the [map fixing the array](../results/admission-comparison.md).
Compact sets have compact images, and the same compact transversals
exclude countable $k$-subcovers. Finally, each product contains
a closed copy of one factor, and $k$-Lindelöfness
[passes to closed subspaces](../../../theorems/closed-subspace-k-lindelof.md). $\blacksquare$
