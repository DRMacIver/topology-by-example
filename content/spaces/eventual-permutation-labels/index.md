---
name: Eventually constant permutation labels on the even positions
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.EventualPermutationLabels.nonempty}
lean:
  type: TopologyByExample.EventualPermutationLabels.Space
  module: TopologyByExample.Spaces.EventualPermutationLabels
forms:
  subject: the eventual permutation label space
---
## Definition

Write $G$ for the group of permutations of $\mathbb R$ with countable
support. Take the sequences of blanks and elements of $G$ which,
from some index onwards, have blanks at all odd indices and one
fixed group element at all even indices. The eventual element may
depend on the sequence. Generate the topology by prescribing a single
group element at a single index. Take the quotient by simultaneous
left multiplication on all labels.

## Description

The space is [ultraconnected](ultraconnected.md), so a
[finite open cover](../../theorems/ultraconnected-implies-dim-at-most-one.md)
must contain the whole space. It is [aspherical](aspherical.md) and
[acyclic](acyclic.md), although its
[fundamental group has torsion](torsion-free-fundamental-group.md).
