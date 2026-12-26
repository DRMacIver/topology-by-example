---
name: Hyperconnected spaces are quasi-H-closed
kind: implication
hypotheses: [hyperconnected]
conclusion: quasi-h-closed
status: lean
lean: TopologyByExample.QuasiHClosedSpace.of_preirreducible
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md) space is [quasi-H-closed](../properties/quasi-h-closed.md).

## Proof

If $X$ is empty, choose the empty subfamily. Otherwise some member of the cover is nonempty.
It meets every nonempty open set by hyperconnectedness, so its closure is $X$. $\blacksquare$
