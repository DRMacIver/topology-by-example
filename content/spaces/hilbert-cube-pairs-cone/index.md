---
name: Cone on the extended map from ordered to unordered Hilbert cube pairs
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.PairCone.nonempty}
lean:
  type: TopologyByExample.PairCone.Space
  module: TopologyByExample.Spaces.PairCone
forms:
  subject: the cone on the extended map from ordered to unordered Hilbert cube pairs
---
## Definition

Let $q:E\to X$ be the [double covering](../hilbert-cube-pairs/results/double-covering.md)
from ordered to unordered pairs of distinct points of the Hilbert cube.
Use the [extension by points for countable subsets](../hilbert-cube-pairs-countable-subsets/index.md)
on both spaces. For the fixed point $o$ of $X$ choose one ordering
$e\in E$ and use $e$ as the fixed point upstairs. Denote the
extensions by $E'$ and $X'$. Extend $q$ to $f:E'\to X'$ by
sending the point indexed by $D$ to the point indexed by $q(D)$.

The cone is the disjoint union of $X'$, $E'$ and a single point $a$
as a set. A set $U$ is open if its traces $T$ on $X'$ and $B$ on
$E'$ are open, $f^{-1}(T)\subseteq B$, and $B=E'$ whenever $a\in U$.

## Description

The map $f$ is continuous. The inverse image under $q$ of a closed
countable set is closed and countable, since each fibre has two points.
This gives the countable closure condition at the added points, and
taking direct images preserves inclusion of indices.

This [semilocally contractible](semilocally-contractible.md)
space is [countably metacompact](countably-metacompact.md) and
[finite-dimensional](finite-dimensional.md). It is
[aspherical](aspherical.md) and its fundamental group at $o$
[has torsion](torsion-free-fundamental-group.md).
