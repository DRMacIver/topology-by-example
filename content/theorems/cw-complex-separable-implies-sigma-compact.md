---
name: Separable CW-complexes are σ-compact
kind: implication
hypotheses: [cw-complex, separable]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CWComplexes.cw_separable_sigmaCompact
---
## Statement

Every [separable](../properties/separable.md) [CW-complex](../properties/cw-complex.md) is [σ-compact](../properties/sigma-compact.md).

## Proof

Start with a countable dense subset $A_0$. Let $A_{k+1}$ be the
union of the closures of the open cells meeting $A_k$. Each $A_k$
is σ-compact by induction. Indeed, a compact set meets
[only finitely many open cells](cw-complex-first-countable-implies-locally-compact.md),
so $A_{k+1}$ is a countable union of compact closed cells.

The union $A=\bigcup_k A_k$ contains the closure of each open cell
it meets. To see that $A$ is closed, proceed by induction on cell
dimension. If $A$ meets the open cell, its intersection with the
closed cell is the whole closed cell. Otherwise the intersection lies
in the image of the boundary sphere, which is closed and covered by
finitely many lower-dimensional closed cells. Intersect this boundary
image with the finite union of the corresponding closed intersections
from the induction hypothesis. This gives exactly the desired closed
intersection. The weak topology gives closedness of $A$, so density
of $A_0$ implies $A=X$. $\blacksquare$
