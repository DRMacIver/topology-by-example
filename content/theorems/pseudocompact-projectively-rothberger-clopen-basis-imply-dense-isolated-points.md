---
name: Dense isolated points in zero-dimensional projectively Rothberger spaces
kind: implication
hypotheses: [pseudocompact, totally-disconnected, zero-dimensional, projectively-rothberger]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.ClopenCantor.dense
---
## Statement

A [pseudocompact](../properties/pseudocompact.md),
[totally disconnected](../properties/totally-disconnected.md),
[zero-dimensional](../properties/zero-dimensional.md) space that is
[projectively Rothberger](../properties/projectively-rothberger.md)
has [dense isolated points](../properties/dense-isolated-points.md).

## Proof

Each nonempty open set contains a nonempty clopen set. By the
[clopen component theorem](pseudocompact-projectively-rothberger-clopen-components.md)
the latter contains a nonempty connected clopen subset, which must be
a singleton. $\blacksquare$
