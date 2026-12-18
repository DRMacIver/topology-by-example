---
name: Four-point Y poset
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FourPointYPoset
  module: TopologyByExample.Spaces.FiniteT0Wave2
forms:
  subject: the four-point Y poset
---
## Definition
The **four-point Y poset** is the four-point set $\{0, 1, 2, 3\}$ equipped with the partial order
$0 < 2 < 3$ and $1 < 2 < 3$ (with $0$ and $1$ incomparable), carrying the upper-set topology whose
open sets are $\emptyset$, $\{3\}$, $\{2, 3\}$, $\{0, 2, 3\}$, $\{1, 2, 3\}$, and $\{0, 1, 2, 3\}$.

## Description
The space is [finite](finite.md) and [T₀](t0.md). It is [hyperconnected](hyperconnected.md)
(since every nonempty open set contains $3$), [not ultraconnected](ultraconnected.md) (since the
closed singletons $\{0\}$ and $\{1\}$ are disjoint), and [not biconnected](biconnected.md).
