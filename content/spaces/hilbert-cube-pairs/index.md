---
name: Unordered pairs of distinct points of the Hilbert cube
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.HilbertPairs.nonempty}
lean:
  type: TopologyByExample.HilbertPairs.Space
  module: TopologyByExample.Spaces.HilbertCubePairs
forms:
  subject: the space of unordered pairs of distinct points of the Hilbert cube
---
## Definition

Let $Q=[0,1]^{\mathbb N}$ be the [Hilbert cube](../hilbert-cube/index.md).
Give $E=\{(x,y)\in Q^2:x\ne y\}$ the subspace topology. Identify
$(x,y)$ with $(y,x)$ to obtain the space $X$ of unordered pairs of
distinct points, with the quotient topology. Write $p:E\to X$ for
the projection.

## Description

This [locally compact](locally-compact.md)
[Hausdorff](t2.md) space is [homogeneous](homogeneous.md)
and [aspherical](aspherical.md). The ordered pairs give a
[double cover](results/double-covering.md) with
[contractible total space](results/contraction.md).
The [fundamental group](results/fundamental-group.md) records
whether a loop interchanges the two points.
