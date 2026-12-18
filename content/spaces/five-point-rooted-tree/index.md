---
name: Five-point rooted tree
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FivePointRootedTree
  module: TopologyByExample.Spaces.FiniteT0Wave2
forms:
  subject: the five-point rooted tree
---
## Definition
The **five-point rooted tree** is the five-point set $\{0, 1, 2, 3, 4\}$ with the partial order
$0 < 1 < 2$, $0 < 1 < 3$, and $0 < 4$ (and no other strict relations), equipped with the upper-set
topology.

## Description
The space is [finite](finite.md), [T₀](t0.md), [connected](connected.md),
[completely normal](completely-normal.md), and [semiregular](semiregular.md), and
[not biconnected](biconnected.md).
