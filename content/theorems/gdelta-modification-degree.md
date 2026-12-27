---
name: Subcovers and the Lindelöf degree of $X_\delta$
kind: general
concerns: {operators: [gdelta-modification], properties: [lindelof-gdelta-modification]}
status: lean
lean: TopologyByExample.Cardinals.gdeltaLindelofDegree_le_iff
---
## Statement

For any infinite cardinal $\kappa$, the Lindelöf degree of
the [$G_\delta$ modification](../operators/gdelta-modification.md) $X_\delta$ is at most $\kappa$ if and only if
every cover of $X$ by $G_\delta$ sets has a subcover of
cardinality at most $\kappa$.

## Proof

Such a cover is open in $X_\delta$, proving necessity.
Conversely, refine any open cover of $X_\delta$ by its basic
open sets. Thin the refinement to a subcover of cardinality
at most $\kappa$, then choose one member of the original
cover containing each retained set. $\blacksquare$
