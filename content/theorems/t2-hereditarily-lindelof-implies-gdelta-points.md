---
name: Points of a hereditarily Lindelöf Hausdorff space are $G_\delta$
kind: implication
hypotheses: [t2, hereditarily-lindelof]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.Cardinals.gdelta_points_of_hereditarilyLindelof
---
## Statement

In a [hereditarily Lindelöf](../properties/hereditarily-lindelof.md) [Hausdorff](../properties/t2.md) space every singleton is a [$G_\delta$ set](../properties/gdelta-points.md).

## Proof

Fix $x$. For each $y\ne x$ choose disjoint open neighbourhoods $U_y$ of $y$ and
$V_y$ of $x$. Countably many of the $U_y$ cover the Lindelöf subspace
$X\setminus\{x\}$. The corresponding $V_y$ have intersection $\{x\}$. $\blacksquare$
