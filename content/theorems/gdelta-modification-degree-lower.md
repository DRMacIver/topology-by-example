---
name: Modification can only increase Lindelöf degree
kind: general
concerns: {operators: [gdelta-modification], properties: [lindelof-gdelta-modification, lindelof]}
status: lean
lean: TopologyByExample.Cardinals.lindelofDegree_le_gdeltaLindelofDegree
---
## Statement

The Lindelöf degree of $X$ is at most that of its [$G_\delta$ modification](../operators/gdelta-modification.md).

## Proof

Each open cover of $X$ is a cover by $G_\delta$ sets, so
the [same bound on subcovers](gdelta-modification-degree.md) works. $\blacksquare$
