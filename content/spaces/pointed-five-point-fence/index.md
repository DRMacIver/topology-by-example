---
name: Pointed five-point fence
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.PointedFivePointFence
  module: TopologyByExample.Spaces.FiniteT0Wave2
forms:
  subject: the pointed five-point fence
---
## Definition
The **pointed five-point fence** is the six-point set $\{0, 1, 2, 3, 4, 5\}$ obtained by adjoining
a bottom element $0$ below the five-point fence $\{1, 2, 3, 4, 5\}$ with relations $0 < 1, 2$,
$1 < 3, 5$, and $2 < 3, 4$, equipped with the upper-set topology.

## Description
The space is [finite](finite.md), [T₀](t0.md), [ultraconnected](ultraconnected.md), and
[semiregular](semiregular.md), and [not completely normal](completely-normal.md).
