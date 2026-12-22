---
name: Three-point extension of the unordered pairs of the Hilbert cube
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.ThreePointPairs.nonempty}
lean:
  type: TopologyByExample.ThreePointPairs.Space
  module: TopologyByExample.Spaces.ThreePointPairs
forms:
  subject: the three-point extension of the unordered pairs of the Hilbert cube
---
## Definition

On the space $X$ of [unordered pairs of distinct points of the Hilbert cube](../hilbert-cube-pairs/index.md),
fix a continuous function $f:X\to\mathbb R$ with compact sublevel sets.
For instance, the reciprocal of the distance between the two points
works for any compatible metric on the cube. Each positive sublevel
is then the image of a closed subset of the compact square disjoint
from the diagonal.

Adjoin three points $c,p,q$. Put $L_p=\mathbb Z$ and
$L_q=\mathbb Z+\tfrac12$. A set $U$ is open if its trace on $X$ is
open and it satisfies both conditions below.

* If $c\in U$, then $X\setminus U$ is countable.
* For each $a\in\{p,q\}\cap U$ there is an $r\in\mathbb R$ such
  that $U$ contains every $x\in X$ with $f(x)>r$ and $f(x)\notin L_a$.

## Description

The space $X$ is [second countable](../hilbert-cube-pairs/second-countable.md),
[locally compact](../hilbert-cube-pairs/locally-compact.md) and
[Hausdorff](../hilbert-cube-pairs/t2.md), hence
[regular](../../theorems/t2-weakly-locally-compact-implies-regular.md)
and [metrizable](../../theorems/regular-t2-second-countable-implies-metrizable.md).

Together $p$ and $q$ give [compactness](compact.md), while $c$
allows a uniform bound on [covering dimension](finite-dimensional.md).
Each new point is a [singleton path component](aspherical.md).
The original path component retains its [fundamental group of order two](torsion-free-fundamental-group.md).
