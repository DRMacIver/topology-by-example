---
name: "Infinite indiscrete spaces are ω-resolvable"
kind: implication
hypotheses: [indiscrete, ~finite]
conclusion: omega-resolvable
status: lean
lean: TopologyByExample.OmegaResolvableSpace.of_indiscrete
---
## Statement

Every [infinite](../properties/finite.md) [indiscrete](../properties/indiscrete.md)
space is [ω-resolvable](../properties/omega-resolvable.md).

## Proof

Choose a sequence of distinct points. Each singleton is dense. $\blacksquare$
