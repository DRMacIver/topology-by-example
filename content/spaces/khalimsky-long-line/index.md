---
name: Two-sided Khalimsky long line
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeAt.nontrivial_of_left}
lean:
  type: TopologyByExample.KhalimskyLongLine.Space
  module: TopologyByExample.Spaces.KhalimskyLongLine
forms:
  subject: the two-sided Khalimsky long line
---
## Definition

Take two copies of the [Khalimsky topology on $\omega_1$](../khalimsky-omega-one-open/index.md).
Identify their least points to a single point $o$. A set is open
if its trace on each copy is open in that copy.

## Description

Every point of the resulting space is a [cut point](cut-point-space.md).
The space is [ω-bounded](omega-bounded.md), yet
[every compact subset is countable](compact-sets-countable.md).
Every continuous real-valued function is [constant](strongly-connected.md).
