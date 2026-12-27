---
name: 'Star selections for locally small covers'
kind: general
concerns:
  properties: [star-compact, star-lindelof]
status: lean
lean: TopologyByExample.StarCover.FamilyStar.locally_small
---
## Statement

In a [star-compact](../properties/star-compact.md) space every locally
finite open cover has a finite subcover. In a [star-Lindelöf](../properties/star-lindelof.md)
space every locally countable open cover has a countable subcover.

## Proof

Call a family small if it is finite in the first case, countable in
the second. For an open cover $\mathcal V$ as in the statement, take
an open neighbourhood $W_x$ of each $x$ meeting only a small family of
members of $\mathcal V$. By shrinking $W_x$ arrange that it lies in
some $V_x\in\mathcal V$.

Choose a small subfamily $\mathcal S$ of the $W_x$ whose union has
full star in this new cover. Retain all members of $\mathcal V$ meeting
some $W\in\mathcal S$. There are only a small number of them. For each
$y$, some $W_z$ through $y$ meets a member of $\mathcal S$. Hence
$V_z$ has been retained and covers $y$. $\blacksquare$
