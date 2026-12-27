---
name: Countably many separating real functions
kind: general
concerns: {properties: [functionally-hausdorff, lindelof-deleted-square]}
status: lean
lean: TopologyByExample.LindelofDeletedSquare.exists_separating
---
## Statement

Let $X$ be [functionally Hausdorff](../properties/functionally-hausdorff.md)
with a [Lindelöf deleted square](../properties/lindelof-deleted-square.md). A countable family of continuous real functions on $X$
separates the points.

## Proof

For each continuous real function $f$ on $X$, the set of pairs
$(x,y)$ satisfying $f(x)\ne f(y)$ is open in $X^2$. These sets cover
the deleted square by functional Hausdorffness. The functions belonging
to a countable subcover separate the points. $\blacksquare$
