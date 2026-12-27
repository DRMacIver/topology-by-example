---
name: "Locally finite ω-resolvable spaces are empty"
kind: implication
hypotheses: [locally-finite, omega-resolvable]
conclusion: empty-space-property
status: lean
lean: TopologyByExample.OmegaResolvableSpace.empty
---
## Statement

Every [locally finite](../properties/locally-finite.md) [ω-resolvable](../properties/omega-resolvable.md)
space is [empty](../properties/empty-space-property.md).

## Proof

A point would have a finite open neighbourhood, whereas
[every nonempty open set is infinite](omega-resolvable-infinite-open.md). $\blacksquare$
