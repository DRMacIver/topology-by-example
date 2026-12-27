---
name: 'A partitioner obstructing maximality'
order: 8
status: lean
lean: TopologyByExample.PsiPartitions.Data.not_maximal_of_partitions
references:
  - source: rodrigues-ronchim-szeptycki-2021-special-sets
    locator: 'Proposition 3.5, p. 7 of the preprint'
---
## Statement

Let $i_0,i_1,\ldots$ be distinct labels in $I$. If their set has
a partitioner, then $\mathcal A$ is not maximal almost disjoint.

## Proof

Take such a partitioner $Z$. For each $n$ choose
$$
k_n\in (A_{i_n}\cap Z)\setminus\bigcup_{m<n} A_{i_m}.
$$
The set of choices is infinite because the trace is almost
contained in $Z$ and meets only finitely many points of each
earlier trace. The $k_n$ are distinct. Each $A_{i_m}$ contains
none of the $k_n$ with $n>m$. Every other trace meets $Z$ in a
finite set, so $\{k_n:n\in\mathbb N\}$ witnesses failure of
maximality. $\blacksquare$
