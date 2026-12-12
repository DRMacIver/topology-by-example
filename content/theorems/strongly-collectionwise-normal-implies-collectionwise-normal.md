---
name: Strongly collectionwise normal spaces are collectionwise normal
kind: implication
hypotheses: [strongly-collectionwise-normal]
conclusion: collectionwise-normal
status: lean
lean: TopologyByExample.collectionwise_of_strongCollectionwise
---
## Statement

Strongly collectionwise normal spaces are collectionwise normal.

## Proof

Given a discrete family of closed sets, let $R$ consist of the pairs of points that do not belong to two distinct members. This is a neighbourhood of the diagonal since every point has a neighbourhood meeting at most one member. Take a neighbourhood $S$ of the diagonal with $S\circ S\subseteq R$ and choose an open neighbourhood $U_x$ of each $x$ with $U_x\times U_x\subseteq S$. Expand each member by the union of the $U_x$ over its points. If $U_x$ and $U_y$ intersect, then $(x,y)\in R$, so distinct members have disjoint expansions. $\blacksquare$
