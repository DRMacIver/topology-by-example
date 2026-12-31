---
name: "Star selections bound locally finite families of open sets"
kind: general
concerns:
  properties: [star-compact, star-lindelof]
status: lean
lean: TopologyByExample.StarCover.FamilyStar.small_nonempty
---
## Statement

Suppose that each nonempty open set in $X$ contains the closure
of a singleton. Let $(U_i)_{i\in I}$ be a locally finite family of
open sets, so that every point has a neighbourhood meeting $U_i$
for only finitely many $i$. The set of indices $i$ with $U_i\ne\emptyset$
is finite if $X$ is [star-compact](../properties/star-compact.md)
and countable if $X$ is [star-Lindelöf](../properties/star-lindelof.md).

## Proof

Restrict the family to the indices with $U_i\ne\emptyset$. It
remains locally finite, and each member contains the closure of a
singleton. The [bound for such families](star-selections-open-point-closures.md)
gives the conclusion. $\blacksquare$
