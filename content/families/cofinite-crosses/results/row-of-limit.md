---
name: Limits of sequences on a graph
order: 6
status: lean
lean: TopologyByExample.CofiniteCross.row_of_limit
---
## Statement

Suppose $D$ meets each column in at most one point. Every convergent
sequence in $D$ uses only finitely many rows and its limit belongs to
one of them.

## Proof

The sequence together with its limit is compact. Thus
[finitely many lines](compact-sets.md) cover it. Each of the finitely
many columns in this cover contributes at most one further point of
$D$, so the sequence uses only finitely many rows. These rows are
closed, so their union contains the limit. $\blacksquare$
