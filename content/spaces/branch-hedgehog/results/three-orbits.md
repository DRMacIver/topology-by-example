---
name: Exactly three homeomorphism orbits
status: lean
lean: TopologyByExample.BranchHedgehog.three_orbits
---
## Statement

The orbits of the homeomorphism group are the singleton
consisting of the root, the set of all tips, and the set
of all interior points of arms.

## Proof

The [arm exchanges and changes of height](../finitely-many-orbits.md)
give transitivity within each of the indicated sets.

Every homeomorphism fixes the root because it has
[character continuum](character.md), whereas all other
points have countable character in their open punctured arms.

Removing a tip [preserves connectedness](../cut-point-space.md).
Removing an interior point $a_v(t)$ disconnects the space.
The arm coordinate $p_v$ takes the values zero and one on
the complement but never takes the value $t$. Consequently
no homeomorphism sends a tip to an interior point.
$\blacksquare$
