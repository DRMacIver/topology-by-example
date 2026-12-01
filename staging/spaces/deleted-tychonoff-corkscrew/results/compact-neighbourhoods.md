---
name: Compact neighbourhoods of ordinary points
status: lean
lean: TopologyByExample.DeletedTychonoffCorkscrew.exists_compact_mem_nhds_chart
order: 20
---
## Statement

In the two-ended corkscrew, every point represented in a plank quadrant has a compact neighbourhood.

## Proof

Suppose $x$ is represented by $y\in P_n$. Before gluing, all
representatives of $x$ have the same plank coordinates as $y$ and lie
in the quadrants of indices $n-1,n,n+1$. Take a compact neighbourhood
$C$ of those coordinates in the [deleted plank](../../deleted-tychonoff-plank/weakly-locally-compact.md).
The union $O$ of the three copies of the interior of $C$ is open and
contains the entire fibre of $x$. The [quotient map](../../tychonoff-corkscrew/regular.md)
$q$ is closed, so the complement of $q(O^{\mathrm c})$ is an open
neighbourhood of $x$. It is contained in the union of the images of the
three copies of $C$, which is compact. $\blacksquare$
