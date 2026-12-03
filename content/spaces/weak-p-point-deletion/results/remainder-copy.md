---
name: A clopen copy of the remainder
status: lean
lean: TopologyByExample.WeakPPointDeletion.exists_isOpenEmbedding
---
## Statement

There is an open topological embedding of $\mathbb{N}^*$ into $X$. Its image is therefore a clopen subspace of $X$ homeomorphic to $\mathbb{N}^*$.

## Proof

Partition $\mathbb{N}$ into two disjoint infinite subsets (such as the even and odd numbers). Since $p$ is an ultrafilter on $\mathbb{N}$, at least one of the two subsets does not belong to $p$; let $A \subseteq \mathbb{N}$ be that subset, and write $A$ as the range of an injection $q : \mathbb{N} \to \mathbb{N}$.

Pushing ultrafilters forward along $q$ maps $\mathbb{N}^*$ bijectively onto the basic clopen set $A^* = \{u \in \mathbb{N}^* : A \in u\}$, with continuous inverse induced by any left inverse of $q$. Because $A \notin p$, we have $p \notin A^*$, so $A^* \subseteq X$ is a clopen subspace of $X$ homeomorphic to $\mathbb{N}^*$. In particular, the map gives an open embedding of $\mathbb{N}^*$ into $X$. $\blacksquare$
