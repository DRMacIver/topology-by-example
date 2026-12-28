---
name: An open copy in the Katětov extension
kind: general
concerns: {operators: [katetov-extension]}
status: lean
lean: TopologyByExample.KatetovExtension.embedding
---
## Statement

The inclusion of $X$ in its [Katětov extension](../operators/katetov-extension.md)
is an open embedding.

## Proof

Every open set of the extension has open trace on $X$. Conversely
an open subset of $X$ remains open in the extension, since it
contains no added points. $\blacksquare$
