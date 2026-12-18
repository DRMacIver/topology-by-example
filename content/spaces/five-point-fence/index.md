---
name: Five-point fence
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FivePointFence
  module: TopologyByExample.Spaces.FiniteT0Wave2
forms:
  subject: the five-point fence
---
## Definition
The **five-point fence** is the five-point set $\{0, 1, 2, 3, 4\}$ with the partial order
$0 < 4$, $0 < 2$, $1 < 2$, and $1 < 3$ (and no other strict relations), equipped with the
upper-set topology.

## Description
The space is [finite](finite.md), [T₀](t0.md), [connected](connected.md), and
[semiregular](semiregular.md), and [not ultraconnected](ultraconnected.md).
