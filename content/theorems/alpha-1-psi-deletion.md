---
name: 'Detecting pseudonormality by $\alpha_1$ after countable deletions'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, pseudonormal]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.PsiPartitions.Data.one_all_deletions_iff
---
## Statement

For an almost disjoint family $\mathcal A$ of infinite subsets of
$\mathbb N$, write $K(\mathcal A)$ for its compactified
[Ψ-space](../families/psi-spaces/index.md). Then the following
are equivalent.

1. $K(\mathcal A\setminus\mathcal D)$ has $\alpha_1$ for every
   countable $\mathcal D\subseteq\mathcal A$, including $\varnothing$.
2. $K(\mathcal A)$ has $\alpha_1$ and the punctured space
   $\Psi(\mathcal A)$ is [pseudonormal](../properties/pseudonormal.md).

## Proof

*From deletions to pseudonormality.* Taking $\mathcal D=\varnothing$
gives $\alpha_1$ on $K(\mathcal A)$. For a countable
$\mathcal D\subseteq\mathcal A$ put $\mathcal B=\mathcal A\setminus\mathcal D$.
We show that there is a [partitioner](alpha-psi-partitions.md)
for this split. For the empty deletion take $\varnothing$.
Otherwise list the deleted members as rows $D_n$, with repetitions
if finite. Each $D_n$ meets every member of $\mathcal B$ finitely
by almost disjointness. Thus the rows converge to infinity in
$K(\mathcal B)$. The
[$\alpha_1$ selection on integers](compact-psi-alpha-correspondence.md)
gives a set $Z$ almost containing every $D_n$ and meeting every
member of $\mathcal B$ finitely. This is the required partitioner.
The [partitioner criterion](../families/psi-spaces/results/pseudonormality.md)
now gives pseudonormality.

*From pseudonormality to deletions.* The same criterion gives a
partitioner for every countable deletion. By the
[splitting formula](alpha-psi-partitions.md), $\alpha_1$ passes
from $K(\mathcal A)$ to $K(\mathcal B)$. $\blacksquare$

For any one countable deletion, the exact condition is $\alpha_1$
on $K(\mathcal A)$ and a partitioner for that deletion. The
partitioner is necessary by the first argument. The original
$\alpha_1$ is necessary since
[adding countably many tests](alpha-adjoin-one.md) preserves
$\alpha_1$. Sufficiency follows by splitting.

If the puncture is pseudonormal, all five $\alpha$-properties
are invariant under any countable deletion. Indeed splitting
preserves each property on passing to $\mathcal B$ and adding
countably many tests preserves each on returning to $\mathcal A$.

At the other end of the hierarchy,
[$\alpha_4$ after all countable deletions](alpha-4-psi-deletions.md)
is exactly the Fréchet–Urysohn property of the original compactification.
