---
name: 'Countable pracompactness from compact-boundedness and countable $\pi$-weight'
kind: implication
hypotheses: [countable-pi-weight, compact-bounded]
conclusion: countably-pracompact
status: lean
lean: TopologyByExample.CompactBoundedSpace.countablyPracompact
---
## Statement

A [compact-bounded](../properties/compact-bounded.md) space of
[countable $\pi$-weight](../properties/countable-pi-weight.md)
is [countably pracompact](../properties/countably-pracompact.md).

## Proof

There is a [dense compact subset](compact-bounded-countable-pi-weight-dense-compact.md),
and [this subset witnesses countable pracompactness](dense-compact-implies-countably-pracompact.md). $\blacksquare$
