---
name: Clopen components in pseudocompact projectively Rothberger spaces
kind: general
concerns: {properties: [pseudocompact, projectively-rothberger, connected]}
status: lean
lean: TopologyByExample.ClopenCantor.connected
---
## Statement

In a [pseudocompact](../properties/pseudocompact.md)
[projectively Rothberger](../properties/projectively-rothberger.md)
space, every nonempty clopen set contains a nonempty connected clopen set.

## Proof

Otherwise [splitting clopen sets](pseudocompact-splitting-clopens-cantor.md)
gives a continuous surjection onto Cantor space, a separable metrizable
space that [is not Rothberger](../spaces/cantor-set/rothberger.md). $\blacksquare$
