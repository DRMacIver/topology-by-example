---
name: 'Pseudonormality of a Ψ-space as uniform convergence of trimmed tails'
kind: general
concerns:
  properties: [pseudonormal, compact]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.PsiPartitions.Data.pseudonormal_iff_uniform_tails
---
## Statement

Let $\Psi(\mathcal A)$ be the [Ψ-space](../families/psi-spaces/index.md)
of an almost disjoint family of infinite subsets of $\mathbb N$,
and $K(\mathcal A)$ its one-point compactification.

The puncture $\Psi(\mathcal A)$ is
[pseudonormal](../properties/pseudonormal.md) if and only if the
following holds. For each sequence of distinct $a_n\in\mathcal A$,
there is $g:\mathbb N\to\mathbb N$ with $g(n)\ge n$ such that for every
neighbourhood $U$ of infinity and all sufficiently large $n$,
$$
 \{k\in a_n:k>g(n)\}\subseteq U.
$$
The thresholds must be chosen before $U$. Thus any choices from the
trimmed tails tend to infinity.

## Proof

*From pseudonormality to uniform tails.* By the
[partitioner criterion](../families/psi-spaces/results/pseudonormality.md),
pseudonormality gives $Z$ almost containing each listed set and
meeting every unlisted member finitely. Choose $g(n)\ge n$ so that
the tail of $a_n$ lies in $Z$ and misses $a_0,\ldots,a_{n-1}$.
This is possible since the list has distinct members.

Each listed set therefore misses all sufficiently late tails. The
same holds for each unlisted set by its finite intersection with
$Z$. The [compact bound criterion](psi-compact-traces.md) puts
the integers outside $U$ inside finitely many traces together with
a finite set. Hence $U$ contains all sufficiently late tails.

*From uniform tails to pseudonormality.* For a countably
infinite subfamily, list its members
without repetition and let $Z$ be the union of the trimmed tails.
It almost contains every listed member. Each unlisted trace $a$
is contained in a compact basic branch together with its tip,
so the complement of that branch is a neighbourhood of infinity.
Thus $a$ meets only finitely many tails, each in finitely many
points. This makes $Z$ a partitioner. Finite subfamilies have their
own unions as partitioners. $\blacksquare$
