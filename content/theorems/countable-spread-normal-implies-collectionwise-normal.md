---
name: Normal spaces of countable spread are collectionwise normal
kind: implication
hypotheses: [countable-spread, normal]
conclusion: collectionwise-normal
status: lean
lean: TopologyByExample.collectionwiseNormal_of_countableSpread
cross_ids:
  pi-base: [T000661]
---
## Statement

Every [normal](../properties/normal.md) space of
[countable spread](../properties/countable-spread.md) is
[collectionwise normal](../properties/collectionwise-normal.md).

## Proof

Let $\mathcal F$ be a discrete family of closed sets. Ignore empty members,
which may be expanded to the empty set. Select one point from each remaining
member. The selected points are distinct and form a discrete subspace, since
every point has a neighbourhood meeting at most one member of $\mathcal F$.
Thus there are only countably many nonempty members.

For any countable discrete family of closed sets, index the members as
$F_n$ for $n$ in a subset of $\mathbb N$. The union of any subfamily is
closed, since near each point it agrees with a single closed set or is empty.
By normality choose an open neighbourhood $U_n$ of each $F_n$ whose closure
misses the union of all the other members. Then
$U_n \setminus \bigcup_{k<n}\overline{U_k}$ is open, still contains $F_n$,
and misses every earlier $U_k$. These sets give the required disjoint
expansion. $\blacksquare$
