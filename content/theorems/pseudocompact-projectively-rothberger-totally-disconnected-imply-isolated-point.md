---
name: An isolated point in totally disconnected projectively Rothberger spaces
kind: implication
hypotheses: [pseudocompact, totally-disconnected, projectively-rothberger]
conditions: [nonempty]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.ClopenCantor.point
---
## Statement

A nonempty [pseudocompact](../properties/pseudocompact.md),
[totally disconnected](../properties/totally-disconnected.md),
[projectively Rothberger](../properties/projectively-rothberger.md)
space has an [isolated point](../properties/has-isolated-point.md).

## Proof

Apply the [clopen component theorem](pseudocompact-projectively-rothberger-clopen-components.md)
to the whole space. The resulting connected clopen set is a singleton
by total disconnectedness. $\blacksquare$
