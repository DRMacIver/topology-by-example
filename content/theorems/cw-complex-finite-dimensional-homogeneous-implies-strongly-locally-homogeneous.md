---
name: Finite-dimensional homogeneous CW-complexes are strongly locally homogeneous
kind: implication
hypotheses:
- cw-complex
- finite-dimensional
- homogeneous
conclusion: strongly-locally-homogeneous
status: lean
lean: TopologyByExample.CWComplexes.cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md) [homogeneous](../properties/homogeneous.md) [CW-complex](../properties/cw-complex.md) is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

If the space is nonempty, a top-dimensional open cell provides a point with an open Euclidean ball neighbourhood. Inside that ball, finite compositions of compactly supported translations act transitively on smaller open balls while fixing the complement; homogeneity transports this local basis to every point of $X$. $\blacksquare$
