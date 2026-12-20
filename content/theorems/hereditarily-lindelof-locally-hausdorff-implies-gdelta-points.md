---
name: Hereditarily Lindelöf locally Hausdorff spaces have Gδ points
kind: implication
hypotheses: [hereditarily-lindelof, locally-hausdorff]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.Cardinals.gdelta_points_of_locallyHausdorff
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[locally Hausdorff](../properties/locally-hausdorff.md) space has
[$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Choose an open Hausdorff neighbourhood $U$ of $x$. For each
$y\in U\setminus\{x\}$ choose disjoint open sets about $y$ and $x$ in
$U$. Countably many of the neighbourhoods of $y$ cover
$U\setminus\{x\}$. Intersecting $U$ with the corresponding
neighbourhoods of $x$ gives $\{x\}$ as a countable intersection of
open sets in the whole space. $\blacksquare$
