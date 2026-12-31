---
name: 'Locally Hausdorff almost hereditarily Lindelöf spaces have $G_\delta$ points'
kind: implication
hypotheses: [almost-hereditarily-lindelof, locally-hausdorff]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.AlmostHereditarilyLindelof.gdeltaPoints_of_locallyHausdorff
---
## Statement

Every [locally Hausdorff](../properties/locally-hausdorff.md)
[almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md)
space has [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Fix a point $x$ and a Hausdorff open neighbourhood $U$ of $x$.
Each $y\in U\setminus\{x\}$ has an open neighbourhood $V_y$ in $U$
disjoint from some open neighbourhood of $x$ in $U$. Both neighbourhoods
are open in the whole space, so $x\notin\overline{V_y}$.
Countably many of these closures cover $U\setminus\{x\}$.
Intersecting their open complements with $U$ leaves just $\{x\}$. $\blacksquare$
