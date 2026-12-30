---
name: 'When $\mathfrak b>\aleph_1$, concentration on a countable set gives a Lindelöf $G_\delta$ modification'
kind: general
concerns:
  properties: [lindelof-gdelta-modification, lindelof]
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.modification
---
## Statement

Assume [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md).
If a space $X$ contains a countable subset $Q$ such that every
open superset of $Q$ has countable complement, then $X$ has a
[Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md).

## Proof

Apply the [degree bound](countable-core-gdelta-degree.md) with
$\kappa=\aleph_0$. $\blacksquare$
