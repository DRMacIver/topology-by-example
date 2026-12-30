---
value: false
status: lean
lean: TopologyByExample.FilterTree.product_not_fan
---
For $n\in\mathbb N$, take all labels $(i,j)$ with $i\ge n$.
This set meets every filter member. After finite selections at each
$n$, the union has finite intersection with each row $i$, since
only stages $n\le i$ can contribute. The union therefore belongs
to the ideal. This contradicts the
[finite selection test](../../theorems/filter-tree-fan-tightness.md). $\blacksquare$
