---
name: Cocountable Euclidean unit interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CocountableUnitInterval.Space
  module: TopologyByExample.Spaces.NonHausdorffCounterexamples
forms:
  subject: the cocountable Euclidean unit interval
---
## Definition

Endow the unit interval $I = [0, 1]$ with the topology whose open sets are
$\emptyset$ and all Euclidean-open subsets of $[0, 1]$ whose complement in
$[0, 1]$ is countable. Equivalently, this is the meet of the Euclidean topology
and the cocountable topology on $[0, 1]$.

## Description

Because the topology is coarser than the Euclidean topology on $[0, 1]$, the
space is [compact](compact.md), [separable](separable.md), and
[path connected](path-connected.md) (in particular
[not totally path disconnected](totally-path-disconnected.md)), with
[cardinality $\mathfrak{c}$](cardinality-c.md). It is [$T_1$](t1.md) and
[not Hausdorff](t2.md), since any two nonempty open sets have countable
complements and must intersect.

Despite failing to be Hausdorff, it has
[unique sequential limits](unique-sequential-limits.md): any sequence converging
in this topology must also converge in the Euclidean topology, since otherwise a
subsequence converges Euclidean-wise to a distinct point and its compact countable
closure can be removed to produce a separating open neighbourhood. Moreover,
every nonempty open set misses only countably many points, so the space is
[strategically Rothberger](strategically-rothberger.md).
