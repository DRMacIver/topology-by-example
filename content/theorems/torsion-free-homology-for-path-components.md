---
name: Torsion-free homology passes to unions of path components
kind: general
concerns:
  properties: [path-connected, torsion-free-homology]
status: lean
lean: TopologyByExample.ComponentInclusion.torsionFree_of_components
---
## Statement

In a space with [torsion-free homology](../properties/torsion-free-homology.md),
every nonempty union of path components has torsion-free homology.

## Proof

In each degree the integral homology of the union
[embeds as a direct summand](homology-splitting-for-path-components.md)
of the integral homology of the whole space. Every subgroup of a
torsion-free group is torsion-free. $\blacksquare$
