---
name: 'Tail selection forces disjoint subunions in the cofinite ideal'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.Triple.staticTails_iff_subunions
---
## Statement

Fix a point $x$. A *row* is a countably infinite set converging to
$x$, so each neighbourhood of $x$ misses only finitely many of its
points. An *array* $s=(s_i)_{i\in\mathbb N}$ is a sequence of rows.
We call it *disjoint* if the rows are pairwise disjoint.

The *cofinite ideal* $B(s)$ consists of the sets $L\subseteq\mathbb N$
for which one set $A$ converging to $x$ contains all but finitely many
points of $s_i$ for each $i\in L$. In this description a finite set
may serve as $A$, and we allow the whole power set as an ideal.

For any family $P\subseteq\mathcal P(\mathbb N)$, the *tail rule*
for $P$ asks that every disjoint array have $B(s)\cap P\ne\emptyset$.
Equivalently, if each row is enumerated without repetitions, one
can choose a tail in each row indexed by some $E\in P$ so that the
union of the tails converges to $x$.

An ideal $B$ *admits disjoint subunions for $P$* if for every
pairwise disjoint sequence $a_n\in B$ there is some $E\in P$ with
$$
 \bigcup_{n\in E}a_n\in B.
$$
Empty blocks are allowed.

The tail rule for $P$ holds at $x$ if and only if $B(s)$ admits
disjoint subunions for $P$ for every disjoint array $s$ at $x$.

## Proof

*Subunions give tails.* Use the singleton blocks $a_n=\{n\}$.
They belong to $B(s)$ since each $s_n$ converges. The resulting
union is $E$ itself.

*Tails give subunions.* For a disjoint sequence $a_n\in B(s)$
choose a converging set $A_n$ containing almost all of $s_i$
whenever $i\in a_n$. Partition $s_0$ into infinite sets $r_n$.
Make new rows
$$
 t_n=r_n\cup\bigcup_{i\in a_n\setminus\{0\}}(s_i\cap A_n).
$$
These are pairwise disjoint and infinite, even for empty blocks.
Each $t_n$ converges since it is contained in $s_0\cup A_n$.

Choose $E\in P$ and a converging $C$ containing almost all of
$t_n$ for every $n\in E$. Then $C\cup s_0$ contains almost all of
each $s_i$ with $i\in\bigcup_{n\in E}a_n$. For $i\ne 0$ the
exceptions lie among the finitely many points missed first by
$A_n$ in $s_i$, then by $C$ in $t_n$. This proves the claim.
$\blacksquare$

For $P$ the family of infinite sets, the tail rule is
[$\alpha_{1.5}$](../properties/alpha-1-5.md) at $x$.
For $P=\{\mathbb N\}$ it is [$\alpha_1$](../properties/alpha-1.md)
at $x$. To pass from disjoint to arbitrary arrays in this last case,
delete from each row all points of earlier rows. If infinitely many
infinite parts remain, apply the disjoint rule to them. If only
finitely many remain, take their union. Each original row is contained
in the union of finitely many of the parts, including finite ones,
so loses only finitely many points. $\blacksquare$

## A description by functions

On a fixed array the cofinite ideal consists exactly of the sets on
which a family of functions has a
[common eventual upper bound](alpha-row-restrictions.md). This implies
[closure below $\mathfrak b$](alpha-row-closure.md).
