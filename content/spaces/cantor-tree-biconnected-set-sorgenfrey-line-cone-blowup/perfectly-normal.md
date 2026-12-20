---
value: true
status: lean
lean: TopologyByExample.LiphamCone.SorgenfreyCone.perfectlyNormalSpace
---
## Proof

The space is [normal](normal.md), so it suffices that every closed $A \subseteq X$
be a countable intersection of open sets. The trace $A \cap G$ is closed in the metrizable open set
$G$, so it is such an intersection. The Sorgenfrey line, being regular and hereditarily Lindelöf, is
[perfectly normal](../../theorems/regular-hereditarily-lindelof-implies-perfectly-normal.md); so the set of
$f \in F$ with $(p, (f, 1)) \in A$ is the intersection of open sets $V_n \subseteq F$. Then
$A \cap \Phi = \bigcap_n N(V_n, 1/(n + 2))$, since the points of $G$ have positive distance from $p$.
A union of two countable intersections of open sets is again one. $\blacksquare$
