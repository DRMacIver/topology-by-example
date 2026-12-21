---
name: Two-sided tower of circles with squaring maps
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CircleTower.pathConnected, lean_proof: "TopologyByExample.CircleTower.pathConnected.nonempty"}
lean:
  type: TopologyByExample.CircleTower.Space
  module: TopologyByExample.Spaces.CircleTowerEuler
forms:
  subject: the two-sided tower of circles
---
## Definition

Take one copy of the [circle](../circle/index.md) at each integer.
Write $U_i$ for the trace of a subset $U$ on circle $i$, identified
with the unit circle in $\mathbb C$. Declare $U$ open if every $U_i$
is open in the circle and
$$
z^2\in U_{i+1}\quad\Longrightarrow\quad z\in U_i
$$
for all $i$ and $z$. Inverse images under squaring preserve unions
and intersections, so these sets form a topology.

## Description

The tower is [homogeneous](homogeneous.md) and
[path connected](path-connected.md). Its integral homology is
[torsion-free](torsion-free-homology.md) and
[infinitely generated](finitely-generated-homology.md).
Its [Euler characteristic](euler-characteristic-zero.md) is zero.
