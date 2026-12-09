---
name: Finite-dimensional homogeneous CW-complexes are locally compact
kind: implication
hypotheses:
- cw-complex
- finite-dimensional
- homogeneous
conclusion: locally-compact
status: lean
lean: TopologyByExample.CWComplexes.cw_finiteDimensional_homogeneous_locallyCompact
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md) [homogeneous](../properties/homogeneous.md) [CW-complex](../properties/cw-complex.md) is [locally compact](../properties/locally-compact.md).

## Proof

If the space is nonempty, its cells have a finite maximum dimension $N$. Any open $N$-cell is an open Euclidean $N$-ball in $X$, giving a point with a compact neighbourhood; homogeneity transports this compact neighbourhood to every point of $X$. $\blacksquare$
