---
name: Five-point diamond with leaf
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FivePointDiamondWithLeaf
  module: TopologyByExample.Spaces.FiniteT0Wave2
forms:
  subject: the five-point diamond with leaf
---
## Definition
The **five-point diamond with leaf** is the five-point set $\{0, 1, 2, 3, 4\}$ with the partial
order $0 < 1 < 3$, $0 < 2 < 3$, and $0 < 4$ (and no other strict relations), equipped with the
upper-set topology.

## Description
The space is [finite](finite.md), [T₀](t0.md), and [ultraconnected](ultraconnected.md), yet
[not hyperconnected](hyperconnected.md), [not completely normal](completely-normal.md), and
[not semiregular](semiregular.md).
