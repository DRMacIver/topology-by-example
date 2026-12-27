---
name: Maps from P-spaces into a $G_\delta$ modification
kind: general
concerns: {operators: [gdelta-modification], properties: [p-space]}
status: lean
lean: TopologyByExample.GDeltaModification.lift
---
## Statement

If $Y$ is a [P-space](../properties/p-space.md), every continuous map $Y\to X$ is also
continuous as a map to the [$G_\delta$ modification](../operators/gdelta-modification.md) $X_\delta$.

## Proof

The inverse image of each basic open set in $X_\delta$ is a
countable intersection of open subsets of $Y$, hence open. $\blacksquare$
