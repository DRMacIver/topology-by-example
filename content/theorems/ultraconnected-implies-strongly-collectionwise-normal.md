---
name: Ultraconnected spaces are strongly collectionwise normal
kind: implication
hypotheses: [ultraconnected]
conclusion: strongly-collectionwise-normal
status: lean
lean: TopologyByExample.SatV3.stronglyCollectionwiseNormalSpace_of_ultraconnected
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md) space is [strongly collectionwise normal](../properties/strongly-collectionwise-normal.md).

## Proof

Let $R$ be a relation on $X$ such that every point $x$ has an open neighbourhood $U_x$ with $U_x \times U_x \subseteq R$. We show that $R$ holds between any two points $y$ and $z$; then the relation that holds between all pairs is a neighbourhood of the diagonal (take $X$ as the neighbourhood of each point) whose relational square lies in $R$.

By ultraconnectedness there is a point $w$ in the closure of $\{y\}$ and in the closure of $\{z\}$. Every open set containing $w$ therefore contains $y$ and $z$. In particular $y, z \in U_w$, so $R$ holds between $y$ and $z$. $\blacksquare$
