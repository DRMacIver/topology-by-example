---
name: Rigid extension of the integer-punctured plane
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RigidPunctured.Space
  module: TopologyByExample.Spaces.RigidPunctured
forms:
  subject: the rigid extension of the integer-punctured plane
---
## Definition

Take the [integer-punctured plane](../integer-punctured-plane/index.md)
and a sequence $(d_n)_{n\geq 0}$ with dense range in it. Form the
[rigid extension](../../theorems/rigid-retraction.md) by attaching
a chain of $n+1$ points above each $d_n$. An open set has open
trace on the punctured plane and upward closed trace on each chain.
If it contains $d_n$ it must contain the whole $n$th chain.

## Description

This [rigid](rigid.md), [second countable](second-countable.md) space
has [infinitely generated fundamental group](finitely-generated-fundamental-group.md)
and [infinitely generated homology](finitely-generated-homology.md).
