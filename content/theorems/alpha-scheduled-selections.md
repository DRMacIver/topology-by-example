---
name: 'Fibre bounds permit both transversals and hits in infinitely many rows'
kind: general
status: lean
lean: TopologyByExample.Alpha.Triple.Scheduled.requirements
---
## Statement

Let $B\subseteq H\subseteq T$ be [ideals](transversal-single-ideal.md)
on $\mathbb N$ containing the finite sets.
Let $p$ be a [free ultrafilter](../glossary/filter-and-ultrafilter.md)
on $\mathbb N$ with the *P-point property*. This means that for
each sequence $U_n\in p$ there is a $V\in p$ with
$V\setminus U_n$ finite for every $n$. Equivalently, for every
[countable partition with all parts outside $p$](alpha-triple-construction.md)
some member of $p$ meets each part finitely.

Write $D=\mathbb N^2$, $R_i=\{i\}\times\mathbb N$ and
$A_i=\{j\mid (i,j)\in A\}$. Call $A\subseteq D$ *allowed* if
$$
 \{i\mid A_i\in p\}\in B,\qquad
 \{i\mid A_i\text{ is infinite}\}\in H,\qquad
 \{i\mid A_i\ne\emptyset\}\in T .
$$
For a sequence $s=(s_n)$ of subsets of $D$, let $Q_T(s,A)$
require both of the following.

1. If $T$ is [tall](alpha-triple-tests.md), then $A$ meets
   infinitely many $s_n$, counted by index.
2. If $g:\mathbb N\to\mathbb N$ is injective, $g[\mathbb N]\in T$
   and $s_n\subseteq R_{g(n)}$ for all $n$, then $A$ meets
   every $s_n$.

Suppose $B$ is proper. The allowed sets form an ideal containing all $R_i$. Whenever
all $s_n$ are infinite and $U\subseteq\bigcup_n s_n$ contains
all but finitely many points of each $s_n$, some allowed
$A\subseteq U$ satisfies $Q_T(s,A)$.

## Proof

*The ideal.* All three conditions pass to subsets. The labels of
nonempty sections of a union are the union of the corresponding
label sets. This also holds for infinite sections of a binary
union, and for sections belonging to $p$ since $p$ is an
ultrafilter. The ideal laws on $B,H,T$ therefore give closure
under finite unions. Each fibre is allowed, as all three label
sets are singletons. This also gives all finite sets. Since
$B$ is proper, an allowed set cannot contain almost all of every
fibre, as cofinite sections all belong to $p$.

*Transversals.* If a function $g$ as in 2 exists, choose one
point from each $s_n\cap U$. Each such intersection is infinite.
The resulting set has at most one point in each fibre and its
projection belongs to $T$. It is allowed since $p$ is free,
and it meets every input set.

*Other sequences.* Suppose there is no such $g$. If $T$ is
not tall, take $A=\emptyset$. If $T$ is tall, choose distinct
$z_n\in s_n\cap U$ by avoiding the finitely many previous choices.
When infinitely many $z_n$ lie in one fibre, keep those points.
Their set is allowed because it is contained in that fibre.

Otherwise the first coordinates form an infinite set. Take an
infinite subset in $T$ by tallness and keep one of the $z_n$
over each of its labels. As in the transversal case this gives
an allowed set. In both cases the retained points witness hits
at infinitely many indices. $\blacksquare$
