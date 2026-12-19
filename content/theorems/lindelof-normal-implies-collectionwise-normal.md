---
name: Lindelöf normal spaces are collectionwise normal
kind: implication
hypotheses: [lindelof, normal]
conclusion: collectionwise-normal
status: lean
lean: TopologyByExample.collectionwiseNormal_of_lindelof
---
## Statement

Every [Lindelöf](../properties/lindelof.md) [normal](../properties/normal.md)
space is [collectionwise normal](../properties/collectionwise-normal.md).

## Proof

Let $\mathcal F$ be a discrete family of closed subsets of $X$. Cover
$X$ by open sets each meeting at most one member of $\mathcal F$.
A countable subcover meets every nonempty member, so $\mathcal F$ is
countable. Assign distinct natural numbers to its members.

For each $F\in\mathcal F$, the union of the other members is closed
since the family is locally finite. Normality gives disjoint open
neighbourhoods $U_F$ and $V_F$ of $F$ and that union, respectively.
Intersect $U_F$ with all $V_G$ for which the number of $G$ is smaller
than that of $F$. Only finitely many sets occur, so the result is an
open neighbourhood of $F$. For two distinct members the neighbourhood
of the later one lies in the open set disjoint from the neighbourhood
of the earlier one. $\blacksquare$
