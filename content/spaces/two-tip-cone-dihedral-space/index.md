---
name: Cone-dihedral space with two added points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ConeDihedral.WithTips 2
  module: TopologyByExample.Spaces.CountableActionsConeTips
forms:
  subject: the cone-dihedral space with two added points
---
## Definition

Let $X$ be the [cone-dihedral space](../cone-dihedral-space/index.md).
Adjoin two distinct points $p$ and $q$. The nonempty open sets are
$U\cup A$ for nonempty open $U$ in $X$ and arbitrary $A\subseteq\{p,q\}$.
This defines a topology since $X$ is
[hyperconnected](../cone-dihedral-space/hyperconnected.md).

## Description

Interchanging the two added points while translating $X$ gives a
[fixed-point-free homeomorphism](homeomorphism-fixed-point-property.md).
The extension is [compact](compact.md) and
[hyperconnected](hyperconnected.md), and its homeomorphism group
[still fails to be a topological group](compact-open-homeo-group.md)
in the compact-open topology.
