---
name: 'Star-finite refinements and subcovers'
kind: general
concerns:
  properties: [star-compact, star-lindelof]
status: lean
lean: TopologyByExample.StarCover.FamilyStar.subcover
---
## Statement

Let $X$ be [star-compact](../properties/star-compact.md) or
[star-Lindelöf](../properties/star-lindelof.md).
A family of subsets of $X$ admitting an open refinement covering $X$
in which each member meets only finitely many others has a finite
or countable subcover, respectively.

## Proof

Select a finite or countable subfamily of the refinement whose union
has full star. Each selected member meets only finitely many members
of the refinement. Thus all the members meeting the selected union
form a finite or countable cover. Enlarge each to an original member. $\blacksquare$
