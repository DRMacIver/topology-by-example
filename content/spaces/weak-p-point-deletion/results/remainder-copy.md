---
name: A clopen copy of the remainder
status: lean
lean: TopologyByExample.WeakPPointDeletion.exists_isOpenEmbedding
---
## Statement

The space $X$ contains a clopen subspace homeomorphic to $\mathbb N^*$.

## Proof

Choose one of two disjoint infinite subsets of $\mathbb N$ that does not belong to $p$, and write it as the range of an injection $q:\mathbb N\to\mathbb N$. Mapping ultrafilters along $q$ identifies $\mathbb N^*$ with the basic clopen set $(\operatorname{range}q)^*$. A left inverse of $q$ gives the inverse on ultrafilters. This basic set omits $p$, so it is a clopen subspace of $X$. $\blacksquare$
