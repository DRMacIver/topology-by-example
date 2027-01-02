---
name: 'Compact point closures in $R_0$ spaces'
kind: implication
hypotheses: [r0]
conclusion: compact-point-closures
status: lean
lean: TopologyByExample.CompactPointClosures.of_r0
---
## Statement

Every [$R_0$](../properties/r0.md) space has
[compact point closures](../properties/compact-point-closures.md).

## Proof

All points of $\overline{\{x\}}$ are topologically indistinguishable
from $x$. Thus a single open set covering $x$ covers the entire
closure. $\blacksquare$
