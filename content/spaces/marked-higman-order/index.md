---
name: The opposite four-block order with distinct multiplicities
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.MarkedHigman.nonempty}
  - {condition: distinct-class-sizes, status: lean, lean: TopologyByExample.MarkedHigman.distinct}
lean:
  type: TopologyByExample.MarkedHigman.Space
  module: TopologyByExample.Spaces.MarkedHigman
forms:
  subject: the opposite four-block order with distinct multiplicities
---
## Definition

Reverse the $161$-point order defining the
[four-block complex](../higman-four-block-complex/index.md).
Give the reversed order $P$ the upper set topology. Number its elements
from $0$ to $160$ in a fixed order. Replace point $i$ by $i+2$ copies
and take as open sets the inverse images of open sets in $P$ under the
projection forgetting the copy index.

## Description

The result is [aspherical](aspherical.md) and [acyclic](acyclic.md).
Its fundamental group is [nonabelian](abelian-fundamental-group.md).
Two points have the same open neighbourhoods precisely when they are
copies of the same point of $P$, since principal upper sets distinguish
points of $P$. The sizes of these classes are pairwise distinct, so
every homeomorphism preserves each class.
