---
name: Fully T₄ spaces are strongly collectionwise normal
kind: implication
hypotheses: [fully-t4]
conclusion: strongly-collectionwise-normal
status: lean
lean: TopologyByExample.strongCollectionwise_of_fullyT4
---
## Statement

Fully T₄ spaces are strongly collectionwise normal.

## Proof

Given a neighbourhood $R$ of the diagonal, cover the space by open sets $U$ with $U\times U\subseteq R$. Take an open point-star refinement and let $S$ be the union of the squares of its members. If $(x,y),(y,z)\in S$, then $x,z$ lie in the star of $y$ and hence together in one original $U$. Thus $(x,z)\in R$. $\blacksquare$
