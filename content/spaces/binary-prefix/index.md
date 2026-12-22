---
name: Binary prefix tree
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BinaryPrefix
  module: TopologyByExample.Spaces.BinaryPrefix
forms:
  subject: the binary prefix tree
---
## Definition

The points are all finite binary words, including the empty word. For a word
$w$, let $C_w$ consist of $w$ and all its extensions. A set is open if it
contains $C_w$ whenever it contains $w$.

## Description

The two immediate extensions of each word give disjoint open sets
$C_{w0}$ and $C_{w1}$ inside $C_w$. This branching makes the cones
[regular open](semiregular.md), although the only neighbourhood of
the [empty word](has-focal-point.md) is the entire tree.
Every singleton is [nowhere dense](second-category.md).
