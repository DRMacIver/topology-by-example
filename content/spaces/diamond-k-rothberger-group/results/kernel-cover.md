---
name: 'A countable $k$-cover by kernels with no eventual selection'
order: 11
status: lean
lean: TopologyByExample.Alpha.CompactDual.countable_cover
---
## Statement

The [group $G$](../index.md) has a countable
[$k$-cover](../../../properties/k-rothberger.md) $\mathcal V$ by
kernels of nonzero continuous homomorphisms to $\mathbb Z/2\mathbb Z$
such that no sequence from $\mathcal V$ eventually contains each
compact set.

Moreover, for any sequence of compact subsets $L_n$ there is a
compact set $K$ such that for every $n$ some $U\in\mathcal V$
contains $L_n$ and misses a point of $K$.

## Proof

*Choosing the cover.* Such kernels are proper clopen subgroups.
Together they form a $k$-cover by the
[vanishing character result](annihilate.md).
The group is [$k$-Rothberger](../k-rothberger.md), so taking this
same cover at every turn gives a countable $k$-subcover $\mathcal V$.

*Failure of eventual coverage.* Suppose $(U_n)$ in $\mathcal V$
eventually contains each compact set and choose nonzero characters
$\chi_n$ with $U_n=\ker\chi_n$. Then the $\chi_n$ converge to the
zero character by the
[compact-open agreement criterion](../../../theorems/compact-open-finite-agreement.md).
The sequence and its limit form a compact subset of the
[character group](../../diamond-character-group/index.md).
This group is [anticompact](../../diamond-character-group/anticompact.md),
so the range of the sequence is finite. A finite set of nonzero
characters is closed, since point evaluations separate characters.
It cannot have zero in its closure.

*Failure of countably many compact tests.* Choose $U_j\in\mathcal V$
containing $L_0\cup\cdots\cup L_j$. Some compact $K$ fails to lie
in $U_j$ for infinitely many $j$. For each $n$, one such $j\ge n$
gives the required member containing $L_n$. $\blacksquare$

The [group $G$](../index.md) is Hausdorff and is
[a $k_1$-space](continuity.md). Thus the
[countable compact tests theorem](../../../theorems/k1-t2-countable-compact-tests.md)
fails if its strategic hypothesis is weakened to the $k$-Rothberger
property.
