---
name: Spaces whose closed sets are G-delta are countably metacompact
kind: general
status: lean
lean: TopologyByExample.countablyMetacompactSpace_of_closed_gdelta
concerns:
  properties: [countably-metacompact]
---
## Statement

If every closed subset of a space is a countable intersection of open sets,
the space is countably metacompact.

## Proof

Every open set is then a countable union of closed sets. Given a countable
open cover, collect these closed sets into a countable family $F_i$ covering
the space, and choose an original cover member $U_i$ containing each $F_i$.
Assign distinct natural-number indices to this family. Replace $U_i$ by
$U_i\setminus\bigcup_{j<i}F_j$.

Each resulting set is open, since only finitely many closed sets are removed.
The sets cover the space: a point stays in the set associated to the first
$F_i$ containing it. A point in $F_i$ occurs in none of the sets indexed after
$i$, so the refinement is point finite. $\blacksquare$
