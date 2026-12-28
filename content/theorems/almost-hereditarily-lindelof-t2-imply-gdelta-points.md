---
name: "Points in Hausdorff almost hereditarily Lindelöf spaces"
kind: implication
hypotheses: [almost-hereditarily-lindelof, t2]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.AlmostHereditarilyLindelof.gdeltaPoints
---
## Statement

Every [Hausdorff](../properties/t2.md) [almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md) space has [Gδ points](../properties/gdelta-points.md).

## Proof

Fix $x$. For each $y\ne x$ choose an open neighbourhood of $y$
whose closure misses $x$. Countably many of these closures cover
$X\setminus\{x\}$. Their open complements intersect in $\{x\}$. $\blacksquare$
