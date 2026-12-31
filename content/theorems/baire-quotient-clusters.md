---
name: 'Cluster points of quotients in Baire semitopological groups'
kind: general
concerns:
  properties: [baire, t2, admits-topological-group-structure]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.quotient_cluster
---
## Statement

Let $G$ be a group with a [Baire](../properties/baire.md)
[Hausdorff](../properties/t2.md) topology in which multiplication is
separately continuous. If $a_n\to 1$ and $b_n\to 1$, then every cluster
point of $(a_n b_n^{-1})$ is $1$.

## Proof

Suppose $c\ne 1$ is a cluster point. Take disjoint open neighbourhoods
$U$ of $c$ and $V$ of $1$, and put $S=U\cap Vc$. Right translations are
homeomorphisms, so $S$ is an open neighbourhood of $c$.

For $m\in\mathbb N$ let
$$
F_m=\{w\in S : w b_n\in\overline S\text{ for every }n\ge m\}.
$$
These sets are relatively closed in $S$ by continuity of right
translations. They cover $S$ because $w b_n\to w$ by continuity of
left translations. The open subspace $S$ is Baire, so some $F_m$
contains a nonempty open set $W$.

Choose $w\in W$ and put $z=wc^{-1}\in V$. Since $zc=w$,
there are arbitrarily large $n$ with $z a_n b_n^{-1}\in W$.
For such $n\ge m$ we have $za_n\in\overline S\subseteq\overline U$.
This contradicts $za_n\to z\in V$, since $V$ misses $\overline U$.
$\blacksquare$
