---
name: Basic disconnectedness of core-compact F-spaces of countable tightness
kind: implication
hypotheses: [f-space, core-compact, countable-tightness]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.FSpace.basicallyDisconnected_of_coreCompact_tight
---
## Statement

A [core-compact](../properties/core-compact.md) [F-space](../properties/f-space.md)
of [countable tightness](../properties/countable-tightness.md) is
[basically disconnected](../properties/basically-disconnected.md).

## Proof

Every cozero set is open and
[already closed](core-compact-f-space-countable-tightness-closed-cozeros.md).
Hence its closure is open. $\blacksquare$
