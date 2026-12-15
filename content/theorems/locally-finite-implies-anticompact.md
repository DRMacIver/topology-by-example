---
name: Locally finite spaces are anticompact
kind: implication
hypotheses: [locally-finite]
conclusion: anticompact
status: lean
lean: TopologyByExample.LocallyFiniteSpace.anticompact
---
## Statement

Every [locally finite](../properties/locally-finite.md) space is
[anticompact](../properties/anticompact.md).

## Proof

The interiors of the finite neighbourhoods cover the space. Each compact
subset is covered by finitely many of these finite sets and is therefore
finite. $\blacksquare$
