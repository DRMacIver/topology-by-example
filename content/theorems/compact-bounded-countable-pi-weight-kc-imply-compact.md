---
name: 'Compactness in compact-bounded KC spaces of countable $\pi$-weight'
kind: implication
hypotheses: [countable-pi-weight, kc-space, compact-bounded]
conclusion: compact
status: lean
lean: TopologyByExample.CompactBoundedSpace.compact
---
## Statement

A [compact-bounded](../properties/compact-bounded.md)
[KC space](../properties/kc-space.md) of
[countable $\pi$-weight](../properties/countable-pi-weight.md)
is [compact](../properties/compact.md).

## Proof

A [dense compact set](compact-bounded-countable-pi-weight-dense-compact.md)
is closed by the KC property and therefore equals the whole space. $\blacksquare$
