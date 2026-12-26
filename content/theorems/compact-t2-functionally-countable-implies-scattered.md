---
name: Functionally countable compact Hausdorff spaces are scattered
kind: implication
hypotheses: [compact, t2, functionally-countable]
conclusion: scattered
status: lean
lean: TopologyByExample.FunctionallyCountable.scattered
---
## Statement

Every [functionally countable](../properties/functionally-countable.md) [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space is [scattered](../properties/scattered.md).

## Proof

Otherwise it maps [onto the Hilbert cube](nonscattered-compactum-hilbert-cube-image.md).
Composition with a coordinate projection gives a continuous real function
with range $[0,1]$, contradicting functional countability. $\blacksquare$
