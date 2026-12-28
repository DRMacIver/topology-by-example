---
value: true
status: lean
lean: TopologyByExample.CantorRays.cut
---
The space is [strongly connected](strongly-connected.md), hence
[connected](../../theorems/strongly-connected-implies-connected.md).

Removing $(x,0)$ separates the punctured ray over $x$ from
the union of all other rays. The former is open since zero is
closed in the ray. The latter is open since $x$ is closed in $B$.
Indeed each original singleton is closed in the closed Cantor
copy and the complement of any added point is open by definition.

For $a>0$, collapse all rays except the one over $x$ to its origin.
The resulting map to $R$ is continuous on the zero section and
on every ray, hence continuous. After removing $(x,a)$ its image
is $R\setminus\{a\}$, which is
[disconnected](../khalimsky-long-line/cut-point-space.md).
The punctured space is therefore disconnected. $\blacksquare$
