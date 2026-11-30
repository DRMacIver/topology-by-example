---
name: Each line through the origin carries the Euclidean metric
status: lean
lean: TopologyByExample.RadialMetric.isometry_line
order: 1
---
## Statement

For every unit vector $u$ of the plane, the map $t \mapsto tu$ from the real line to $X$ preserves
distances: $d(su, tu) = |s - t|$.

## Proof

The points $su$ and $tu$ lie on the line through the origin in direction $u$, so
$d(su, tu) = \|su - tu\| = |s - t| \, \|u\| = |s - t|$. $\blacksquare$
