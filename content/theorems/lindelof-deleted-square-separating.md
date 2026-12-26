---
name: Countably many open sets separating points
kind: general
concerns: {properties: [t2, lindelof-deleted-square]}
status: lean
lean: TopologyByExample.exists_separating_of_lindelof_deleted_square
---
## Statement

A [Hausdorff](../properties/t2.md) space $X$ with a [Lindelöf deleted square](../properties/lindelof-deleted-square.md)
has a countable family $\mathcal S$ of open sets such that for every
$x\ne y$ some $U\in\mathcal S$ contains $x$ and has $y\notin\overline U$.

## Proof

Open rectangles $U\times V$ with $U\cap V=\emptyset$ cover the
deleted square by Hausdorffness. Take a countable subcover and use the
first factors. For any such rectangle, $V$ misses $\overline U$. $\blacksquare$
