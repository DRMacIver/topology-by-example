---
name: F-spaces in the zero-set sense with at most $\aleph_1$ points are strongly zero-dimensional
kind: general
status: lean
lean: TopologyByExample.ZeroSetFSpace.stronglyZeroDimensional_of_alephOne
concerns:
  properties: [zero-set-f-space, strongly-zero-dimensional]
---
## Statement

Every [F-space in the zero-set sense](../properties/zero-set-f-space.md)
with at most $\aleph_1$ points is
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

Cantor's theorem gives $|X|\le\aleph_1<2^{\aleph_1}$. Apply
[strong zero-dimensionality below $2^{\aleph_1}$](zero-set-f-space-below-power-aleph-one-strongly-zero-dimensional.md).
$\blacksquare$
