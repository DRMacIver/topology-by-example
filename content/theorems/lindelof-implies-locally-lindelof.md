---
name: "The Lindelöf property implies the local Lindelöf property"
kind: implication
hypotheses: [lindelof]
conclusion: locally-lindelof
status: lean
lean: TopologyByExample.LocallyLindelofSpace.of_global
---
## Statement

If $X$ is [Lindelöf](../properties/lindelof.md), then $X$ is [locally Lindelöf](../properties/locally-lindelof.md).

## Proof

Take $X$ itself as a neighbourhood of every point. $\blacksquare$
