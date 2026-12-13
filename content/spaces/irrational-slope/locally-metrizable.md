---
value: true
status: lean
lean: TopologyByExample.LocalMore.irrational
---
## Proof

Take a basic neighbourhood of $p$. It is countable, first countable and
Hausdorff. To see regularity, shrink a basic neighbourhood of any point
$y$ in it by halving its radius. Axis points in the closure of the smaller
neighbourhood lie within the halved radius of one of the two projections
of $y$, allowing equality. Thus they lie in the original neighbourhood.
The only other possible point is $p$. If it must be excluded, shrink
further at $y$ using disjoint neighbourhoods of $y$ and $p$.
The subspace is second countable and hence
[metrizable](../../theorems/regular-t2-second-countable-implies-metrizable.md). $\blacksquare$
