---
name: A compact Hausdorff Rothberger space is scattered
kind: implication
hypotheses: [compact, t2, rothberger]
conclusion: scattered
status: lean
lean: TopologyByExample.ScatteredSpace.of_compact_rothberger
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
[Rothberger](../properties/rothberger.md) space is [scattered](../properties/scattered.md).

## Proof

Otherwise it maps [onto the Hilbert cube](nonscattered-compactum-hilbert-cube-image.md),
and therefore onto $[0,1]$. The interval would be
[Rothberger](rothberger-countable-images.md).
But a connected Rothberger space admits only
[constant continuous real functions](connected-rothberger-implies-strongly-connected.md),
contradicting continuity of the identity on the interval. $\blacksquare$
