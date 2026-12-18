---
name: Four-point asymmetric fork
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FourPointAsymmetricFork
  module: TopologyByExample.Spaces.FiniteT0Wave2
forms:
  subject: the four-point asymmetric fork
---
## Definition
The **four-point asymmetric fork** is the four-point set $\{0, 1, 2, 3\}$ with the partial order
$0 < 1 < 2$ and $0 < 3$ (and no other strict relations), equipped with the upper-set topology.

## Description
The space is [finite](finite.md), [T₀](t0.md), [connected](connected.md), and
[completely normal](completely-normal.md), yet [not hyperconnected](hyperconnected.md),
[not semiregular](semiregular.md), and [not biconnected](biconnected.md).
