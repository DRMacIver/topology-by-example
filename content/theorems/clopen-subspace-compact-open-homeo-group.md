---
name: The compact-open group property passes to clopen subspaces
kind: general
status: lean
lean: TopologyByExample.HomeoGroups.compactOpenHomeoGroup_of_isClopen
concerns:
  properties: [compact-open-homeo-group]
---
## Statement

If $X$ has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md)
and $A$ is clopen in $X$, then $A$ also has a compact-open topological homeomorphism group.

## Proof

Both $A$ and $X \setminus A$ are open, so $X$ is the
[disjoint sum](../operators/sum.md) of these two subspaces. The conclusion follows
because [the property passes to each summand](sum-compact-open-homeo-group-reflects.md).
$\blacksquare$
