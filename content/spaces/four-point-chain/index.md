---
name: Four-point chain
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FourPointChain
  module: TopologyByExample.Spaces.FiniteT0Wave2
forms:
  subject: the four-point chain
---
## Definition
The **four-point chain** is the totally ordered four-point set $\{0 < 1 < 2 < 3\}$ equipped with
the upper-set topology, whose open sets are $\emptyset$, $\{3\}$, $\{2, 3\}$, $\{1, 2, 3\}$, and
$\{0, 1, 2, 3\}$.

## Description
The space is [finite](finite.md), [T₀](t0.md), [hyperconnected](hyperconnected.md), and
[completely normal](completely-normal.md), since its open sets are linearly ordered by inclusion,
and [not biconnected](biconnected.md).
