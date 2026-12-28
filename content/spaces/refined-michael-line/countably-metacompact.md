---
value: false
status: lean
lean: TopologyByExample.MichaelLine.refined_not_countablyMetacompact
---
Enumerate the rationals without repetition as $(q_j)_{j\in\mathbb N}$
and put $F_n=\{q_j:j\ge n\}$. Every subset of $\mathbb Q$ is closed
by the [neighbourhood description](index.md), so the $F_n$ are
decreasing closed sets with empty intersection.

For each $n$ let $G_n$ be an open superset of $F_n$. At each point
of $F_n$ choose a Euclidean open interval about it whose irrational
points all lie in $G_n$. The union $U_n$ of these intervals contains
$F_n$, hence is dense in the Euclidean line. The Baire category theorem
gives an irrational in every $U_n$ simultaneously, by intersecting
also with the open dense sets $\mathbb R\setminus\{q_j\}$.
This point lies in every $G_n$, contrary to the
[decreasing closed-set criterion](../../theorems/countably-metacompact-decreasing-closed-sets.md). $\blacksquare$
