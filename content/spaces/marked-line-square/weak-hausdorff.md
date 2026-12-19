---
value: true
status: lean
lean: TopologyByExample.MarkedLineSquare.weak
---
The one-point compactification of the rationals is
[KC](../../theorems/one-point-compactification-sequential-kc.md)
since the rationals are metrizable. Thus it is
[weak Hausdorff](../../theorems/kc-space-implies-weak-hausdorff.md),
and its [square](../../theorems/product-weak-hausdorff.md) is too.

Let $K$ be the image of a compact Hausdorff space under a continuous
map to $X$. Restricting the map to the closed inverse image of $Y$
shows that $K\cap Y$ is closed in $Y$. Bounded closed intervals
of the line are closed in $X$, since the marker sequences eventually
leave them. On each such interval the trace of $K$ is compact,
hence closed. Thus $K$ has closed trace on the line.

For each $i$ the set consisting of $b_i$ and the marked points
$\pm\pi(i,n)$ is closed in $X$. Its trace on the line is closed,
its trace on $Y$ is a singleton and the markers for other indices
miss it. If $b_i\notin K$, its intersection with $K$ is a compact
subset of the integers, hence finite. Thus $X\setminus K$ passes
the marker tests and is open. $\blacksquare$
