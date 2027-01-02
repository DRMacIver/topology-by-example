---
name: 'Failure of both transversal dichotomies in every neighbourhood'
status: lean
lean: TopologyByExample.CantorCubeContinuum.star_neighbourhoods
---
## Statement

Let $x\in G$ and let $U$ be a neighbourhood of $x$. Both the
[full transversal dichotomy](../../../properties/full-transversal-dichotomy.md)
and the [partial transversal dichotomy](../../../properties/partial-transversal-dichotomy.md)
fail at $x$ in the subspace $U$.

## Proof

The space $G$ is [uniquely homogeneous](../uniquely-homogeneous.md)
and hence [homogeneous](../../../theorems/uniquely-homogeneous-implies-homogeneous.md).
Thus [one point tests either dichotomy](../../../theorems/transversal-homogeneous-point.md).
Since $G$ [fails the full dichotomy](../full-transversal-dichotomy.md)
and [fails the partial dichotomy](../partial-transversal-dichotomy.md),
both fail at $x$. The [neighbourhood test](../../../theorems/transversal-subspace-at.md)
gives the same two failures at $x$ in $U$. $\blacksquare$
