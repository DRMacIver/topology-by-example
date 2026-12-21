---
name: Antipodal sequences with a cocountable point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.AntipodalTip.Space
  module: TopologyByExample.Spaces.AntipodalTipProfile
forms:
  subject: the space of antipodal sequences with a cocountable point
---
## Definition

Let $X$ be the [antipodal quotient of the nonzero real sequences](../antipodal-sequences/index.md).
Adjoin a point $p$. Keep all open subsets of $X$ open, and declare
that the open sets containing $p$ are precisely the complements in
$X\cup\{p\}$ of closed countable subsets of $X$.

## Description

A single member of an open cover leaves only countably many points
to cover. This gives both [Lindelöfness](lindelof.md) and a way to
[bound the covering dimension by one](dim-at-most-one.md).
Yet the space remains [aspherical](aspherical.md) and has
[torsion in the fundamental group](torsion-free-fundamental-group.md)
at each original point.
