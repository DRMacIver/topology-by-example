---
name: Columns missed by an open set
order: 10
when: [countable-rows]
status: lean
lean: TopologyByExample.CofiniteCross.countable_missed
---
## Statement

Suppose $B$ is countable. If an open set contains an entire column,
then at most countably many columns fail to lie in it.

## Proof

The given column meets every row. Thus on each row the open set omits
only finitely many points. Their column labels form a finite set for each
row, and there are only countably many rows. $\blacksquare$
