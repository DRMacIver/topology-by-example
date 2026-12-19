---
name: A dense connected open subspace failing countable dense homogeneity
status: lean
lean: TopologyByExample.VanMillCubes.exists_not_cdh_open
order: 5
references:
  - {source: van-mill-2008-rigid-open, locator: 'Theorem 4.1, p. 96'}
---
## Statement

Although $Y$ is [countable dense homogeneous](../countable-dense-homogeneous.md),
it has a dense connected open subspace which fails this property.

## Proof

The [rigid open subspace](rigid-open-subspace.md) is separable since
$Y$ is [second countable](../second-countable.md). If it were countable
dense homogeneous, [rigidity and separability](../../../theorems/cdh-rigid-separable-implies-subsingleton.md)
would force it to have at most one point. $\blacksquare$
