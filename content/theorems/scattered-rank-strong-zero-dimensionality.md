---
name: Failure of strong zero-dimensionality before collapsing the real label fibres
kind: general
concerns:
  properties: [scattered, zero-dimensional, strongly-zero-dimensional]
  spaces: [scattered-rank-single-quotient, scattered-rank-double-quotient]
status: lean
lean: TopologyByExample.Scatter.not_stronglyZeroDimensionalSpace
---
## Statement

The space $X$ of the
[scattered rank construction](../spaces/scattered-rank-single-quotient/index.md)
before collapse is not
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

The label $h$ is continuous, so the fibres over $0$ and $1$ are
zero sets of $h$ and $h-1$. They are disjoint and
[no clopen set separates them](scattered-rank-fibres-inseparable.md).
$\blacksquare$
