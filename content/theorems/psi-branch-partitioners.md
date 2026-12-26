---
name: 'Partitioners of branches and relative Borel sets'
kind: general
status: lean
lean: TopologyByExample.PsiPartitions.branches.partitioner_iff
references:
  - source: rodrigues-ronchim-szeptycki-2021-special-sets
    locator: 'Proposition 2.2, p. 3 of the preprint'
---
## Statement

Let $T\subseteq 2^{\mathbb N}$ and $S\subseteq T$. In the
[branch family](../families/psi-spaces/index.md) on $T$, the set
$S$ has a partitioner if and only if both $S$ and $T\setminus S$
are $G_\delta$ in $T$.

## Proof

*Sufficiency.* Write $S=\bigcup_n F_n$ and
$T\setminus S=\bigcup_n G_n$ with each $F_n,G_n$ relatively
closed. For a finite binary string $s$, put
$[s]=\{x\in T:s\text{ is a prefix of }x\}$. Include the code
of $s$ in $Z$ if for some $n$,
$$
[s]\cap F_n\ne\varnothing,\qquad
[s]\cap \bigcup_{i\le n}G_i=\varnothing.
$$
For $x\in F_n$ the cylinders of its prefixes all meet $F_n$
and eventually miss this finite union, so almost all its prefix
codes lie in $Z$. For $x\in G_n$ all the cylinders meet $G_n$
and eventually miss every $F_i$ with $i<n$. Hence only finitely
many prefix codes lie in $Z$.

*Necessity.* Given a partitioner $Z$, a branch belongs to $S$
precisely when infinitely many of its prefix codes lie in $Z$.
At each fixed length membership of the prefix code in $Z$ is
open in $T$. Requiring such a prefix at some length beyond each
given bound gives a $G_\delta$ description. Using $\mathbb N\setminus Z$
in place of $Z$ gives the other $G_\delta$ description. $\blacksquare$
