---
name: Countable subcovers of covers by $G_\delta$ sets
kind: general
concerns: {properties: [lindelof-gdelta-modification]}
status: lean
lean: TopologyByExample.LindelofGDeltaModification.iff_covers
---
## Statement

A space $X$ has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md) if and only if every cover by
$G_\delta$ sets has a countable subcover.

## Proof

Apply the [subcover criterion](gdelta-modification-degree.md)
with $\kappa=\aleph_0$. $\blacksquare$
