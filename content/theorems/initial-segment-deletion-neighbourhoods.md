---
name: 'Lindelöf neighbourhoods in the Toronto spaces with deletions'
kind: general
concerns:
  properties: [toronto, locally-lindelof]
status: lean
lean: TopologyByExample.DeletionToronto.local_iff
---
## Statement

The [Toronto space $X_\mu$](initial-segment-deletion-toronto.md)
is [locally Lindelöf](../properties/locally-lindelof.md) if and only if
$\mu=\aleph_0$.

## Proof

When $\mu=\aleph_0$, take any open cover of $[0,x]$. A member containing
$x$ leaves only countably many points to cover. This gives a Lindelöf
open neighbourhood of $x$.

For larger $\mu$, put $\nu=\mu^+$. Each neighbourhood of $\nu$ contains
a subset of $[0,\nu)$ of cardinality $\mu$. Such a set is
[closed discrete](initial-segment-deletion-cardinals.md), ruling out
Lindelöfness of that neighbourhood. $\blacksquare$
