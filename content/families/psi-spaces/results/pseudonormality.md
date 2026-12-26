---
name: 'Pseudonormality and countable subfamilies'
order: 5
status: lean
lean: TopologyByExample.PsiPartitions.Data.pseudonormalSpace_iff
references:
  - source: rodrigues-ronchim-szeptycki-2021-special-sets
    locator: 'Proposition 3.2, p. 7 of the preprint'
---
## Statement

The space $\Psi(\mathcal A)$ is
[pseudonormal](../../../properties/pseudonormal.md) if and only if
every countable $S\subseteq I$ has a partitioner.

## Proof

*Sufficiency.* Let $F,G$ be disjoint closed sets with $F$
countable. Only countably many tips belong to $F$, so there is
a partitioner for their labels. The [clopen separation result](clopen.md)
gives disjoint open neighbourhoods of $F$ and $G$.

*Necessity.* Given a countable $S\subseteq I$, divide the
[closed discrete set of tips](tips.md) into the tips with labels
in $S$ and the rest. Both sets are closed and the first is
countable. Choose disjoint open neighbourhoods $U,V$ of them,
respectively. Every $A_i$ with $i\in S$ is almost contained in
$U$, and every other trace is almost contained in $V$. Thus
$U\cap\mathbb N$ is a partitioner for $S$. $\blacksquare$
