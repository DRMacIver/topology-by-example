---
name: Continuity under $G_\delta$ modification
kind: general
concerns: {operators: [gdelta-modification]}
status: lean
lean: TopologyByExample.GDeltaModification.continuous_map
---
## Statement

Every continuous map $f:X\to Y$ gives a continuous map
$X_\delta\to Y_\delta$ of the [$G_\delta$ modifications](../operators/gdelta-modification.md).

## Proof

Each basic open set of $Y_\delta$ is a countable intersection
of open sets of $Y$. Its preimage is a countable intersection of
open sets of $X$ and hence open in $X_\delta$. $\blacksquare$
