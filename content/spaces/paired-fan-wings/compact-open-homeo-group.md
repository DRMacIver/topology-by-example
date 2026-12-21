---
value: true
status: lean
lean: TopologyByExample.PairedFan.compactOpen
---
Point closures are finite. In a fan the only possible points in
the closure of a singleton are the hubs and points on the same arm
as the given point, with just the hubs for a hub. In the larger
space take the corresponding finite sets in all three copies and
add the poles. A pole has just its own pair as closure.

If $h(x)$ lies in the least neighbourhood of $x$ for a homeomorphism
$h$, then $\overline{\{x\}}\subseteq\overline{\{h(x)\}}$.
These finite sets have the same cardinality and hence are equal.
Apply the [criterion for Alexandrov spaces](../../theorems/alexandrov-comparable-orbits.md). $\blacksquare$
