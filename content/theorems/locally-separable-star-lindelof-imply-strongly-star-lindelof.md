---
name: Star-Lindelöfness in locally separable spaces
kind: implication
hypotheses: [locally-separable, star-lindelof]
conclusion: strongly-star-lindelof
status: lean
lean: TopologyByExample.StarCover.StarLindelof.strongly_of_locallySeparable
---
## Statement

Every [locally separable](../properties/locally-separable.md)
[star-Lindelöf](../properties/star-lindelof.md) space is
[strongly star-Lindelöf](../properties/strongly-star-lindelof.md).

## Proof

Given an open cover $\mathcal U$, intersect its members with
the interiors of separable neighbourhoods to form an open
refinement $\mathcal V$. Choose countably many members of
$\mathcal V$ whose union $A$ has full star in $\mathcal V$.

Each chosen member lies in a separable neighbourhood. Take a
countable dense subset of each of these neighbourhoods and let
$D$ be their union. Then $D$ is countable and $A\subseteq\overline D$.
Every point lies in a member of $\mathcal V$ meeting $A$. Since
this member is open it meets $D$, and so does any member of
$\mathcal U$ containing it. Hence $D$ has full star in
$\mathcal U$. $\blacksquare$
