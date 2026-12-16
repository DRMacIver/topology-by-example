---
name: Rigid extension of the rationals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RigidRationals.Space
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle08
forms:
  subject: the rigid extension of the rationals
---
## Definition

Apply the [rigid extension construction](../../theorems/rigid-retraction.md)
to the [rational line](../rationals/index.md). Choose a sequence $(d_n)_{n\ge 0}$
with dense range in $\mathbb Q$, and at $d_n$ attach a chain $C_n$ of $n+1$
new points. An open set has open trace on $\mathbb Q$, meets each chain
in a final segment, possibly empty, and includes $C_n$ whenever it contains
$d_n$. These conditions are preserved by arbitrary unions and finite intersections.

## Description

The different chain lengths make the extension [rigid](rigid.md).
The first chain already [obstructs cozero complementation](cozero-complemented.md).
