---
name: The homeomorphism group has exactly three orbits
status: lean
lean: TopologyByExample.BranchHedgehog.three_orbits
---
## Statement

The homeomorphism group of the
[hedgehog with branch-dependent neighbourhoods](../index.md) has exactly
three [orbits](../../../properties/finitely-many-orbits.md).

## Proof

The [arm exchanges and changes of height](../finitely-many-orbits.md)
act transitively on the set of tips and on the set of interior
points of arms. With the root this leaves at most three orbits.

Every homeomorphism fixes the root because it has
[character continuum](character.md), whereas all other
points have countable character in their open punctured arms.

Removing a tip [preserves connectedness](../cut-point-space.md).
Removing an interior point $a_v(t)$ disconnects the space.
The arm coordinate $p_v$ takes the values zero and one on
the complement but never takes the value $t$. Consequently
no homeomorphism sends a tip to an interior point.
$\blacksquare$

The orbits are the singleton consisting of the root, the set of all
tips, and the set of all interior points of arms.
