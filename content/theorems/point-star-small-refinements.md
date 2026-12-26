---
name: 'Point multiplicities and subcovers'
kind: general
concerns:
  properties: [strongly-star-compact, strongly-star-lindelof]
status: lean
lean: TopologyByExample.StarCover.PointStar.subcover
---
## Statement

Let $X$ be [strongly star-compact](../properties/strongly-star-compact.md)
or [strongly star-Lindelöf](../properties/strongly-star-lindelof.md).
A family of subsets of $X$ admitting a point-finite or point-countable
open refinement covering $X$, respectively, has a finite or countable
subcover, respectively.

## Proof

Take a finite or countable set of points with full star for the
refinement. Keep all members of the refinement containing any selected
point. They cover by construction. There are finitely many or countably
many of them, since the multiplicity at each selected point has that
bound. For each retained set choose an original member containing it. $\blacksquare$
