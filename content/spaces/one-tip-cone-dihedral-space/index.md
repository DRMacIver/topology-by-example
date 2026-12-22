---
name: Cone-dihedral space with one added point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ConeDihedral.WithTips 1
  module: TopologyByExample.Spaces.CountableActionsConeTips
forms:
  subject: the cone-dihedral space with one added point
---
## Definition

Let $X$ be the [cone-dihedral space](../cone-dihedral-space/index.md).
Adjoin one point $p$. The nonempty open sets are $U$ and $U\cup\{p\}$
for nonempty open $U$ in $X$. This defines a topology since $X$ is
[hyperconnected](../cone-dihedral-space/hyperconnected.md).

## Description

The added point is [fixed by every homeomorphism](homeomorphism-fixed-point-property.md).
The extension is [compact](compact.md) and
[hyperconnected](hyperconnected.md), and its homeomorphism group
[still fails to be a topological group](compact-open-homeo-group.md)
in the compact-open topology.
