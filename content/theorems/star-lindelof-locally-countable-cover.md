---
name: Locally countable families covering closed sets
kind: general
concerns:
  properties: [star-lindelof]
status: lean
lean: TopologyByExample.StarCover.StarLindelof.countable_subcover
---
## Statement

In a [star-Lindelöf](../properties/star-lindelof.md) space let
$\mathcal B$ be a family of open sets covering a closed set $D$.
If each point of the space has a neighbourhood meeting only countably
many members of $\mathcal B$, some countable subfamily covers $D$.

## Proof

Adjoin the complement of $D$ to $\mathcal B$ and take an open refinement
$\mathcal U$ covering the space in which each member meets only countably
many members of $\mathcal B$. Choose a countable subfamily of $\mathcal U$
whose union has full star. Only countably many members of $\mathcal B$
meet that union. They cover $D$, since each point of $D$ lies in a
member of $\mathcal U$ meeting the union, and that member is contained
in a member of $\mathcal B$. $\blacksquare$
