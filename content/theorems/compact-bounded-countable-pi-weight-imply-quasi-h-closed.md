---
name: 'Quasi-H-closedness from compact-boundedness and countable $\pi$-weight'
kind: implication
hypotheses: [countable-pi-weight, compact-bounded]
conclusion: quasi-h-closed
status: lean
lean: TopologyByExample.CompactBoundedSpace.quasiHClosed
---
## Statement

A [compact-bounded](../properties/compact-bounded.md) space of
[countable $\pi$-weight](../properties/countable-pi-weight.md)
is [quasi-H-closed](../properties/quasi-h-closed.md).

## Proof

Choose a [dense compact set](compact-bounded-countable-pi-weight-dense-compact.md).
For any open cover, finitely many members cover this compact set and
therefore have [dense union](quasi-h-closed-dense-union.md). $\blacksquare$
