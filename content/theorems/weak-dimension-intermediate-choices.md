---
name: Disjoint choices of intermediate indices in weakly infinite dimension
kind: general
concerns:
  properties: [weakly-infinite-dimensional, normal]
status: lean
lean: TopologyByExample.WeaklyInfiniteDimensionalSpace.intermediate_often
---
## Statement

Suppose $X$ is [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md).
For each $n\in\mathbb N$ take a locally finite open cover
$(U_{ni})_{i\in\mathbb N}$ of $X$. There are open sets $W_{ni}$,
pairwise disjoint for each fixed $n$, such that

* each $x\in W_{ni}$ belongs to $U_{nj}\cap U_{nk}$ for some
  $j\le i\le k$,
* for every $x$ and arbitrarily large $n$, some $W_{ni}$ contains $x$.

## Proof

The space is [normal](weakly-infinite-dimensional-implies-normal.md).
Replace each cover by a [cover with intermediate indices](intermediate-open-cover.md)
$(V_{ni})_i$. Let $A_n$ be the union of the sets with even indices
and $B_n$ the union of those with odd indices. Each of these unions
is disjoint, since only consecutive indices can give intersecting sets.

Partition the stages $n$ into infinitely many infinite subsequences.
Within each subsequence apply weak infinite dimension to the closed
pairs $(X\setminus B_n,X\setminus A_n)$. The complements of the
resulting partitions cover $X$. Each complement is a disjoint union
of open sets $P_n,Q_n$ with $X\setminus B_n\subseteq P_n$ and
$X\setminus A_n\subseteq Q_n$. Thus $P_n\subseteq A_n$ and
$Q_n\subseteq B_n$.

For even $i$ put $W_{ni}=P_n\cap V_{ni}$ and for odd $i$ put
$W_{ni}=Q_n\cap V_{ni}$. These sets are disjoint at each stage,
and their union over $i$ is $P_n\cup Q_n$. Every point is reached
in every subsequence, hence at arbitrarily late stages. $\blacksquare$
