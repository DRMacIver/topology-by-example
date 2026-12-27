---
name: Countable deletions and groupable ω-subcovers
kind: general
concerns:
  properties: [omega-choose-groupable, second-countable, t1]
status: lean
lean: TopologyByExample.CountableDeletion.omegaChooseGroupable_iff
---
## Statement

Let $X$ be a [second countable](../properties/second-countable.md)
[$T_1$](../properties/t1.md) space. On the same set give $X'$ the topology
with basis all $V\setminus C$ for $V$ open in $X$ and $C$ countable.
Then $X'$ has the [groupable ω-subcover property](../properties/omega-choose-groupable.md)
if and only if $X$ does.

## Proof

*From $X'$ to $X$.* The identity is a
[continuous surjection](omega-choose-groupable-continuous-images.md).

*From $X$ to $X'$.* Let $\mathcal U$ be an open $\omega$-cover of $X'$.
For each $U\in\mathcal U$ choose a proper open set $V(U)$ of $X$ containing
$U$ with $V(U)\setminus U$ countable. Indeed, the union of all open sets
$V$ of $X$ with $V\setminus U$ countable contains $U$ and is the union of
countably many such $V$ by second countability. Removing one point outside
$U$ if necessary leaves the union open.

*Grouping with a prescribed finite set.* For each finite $A\subseteq X$,
the sets $V(U)$ with $A\subseteq U\in\mathcal U$ form an $\omega$-cover
of $X$. To cover a finite $F$, take a member of $\mathcal U$ containing
$F\cup A$. Choose a groupable $\omega$-subcover and replace each of its
members by one corresponding $U$ containing $A$. This gives disjoint
nonempty finite blocks $\mathcal B(A,k)$ for $k\in\mathbb N$. For each
finite $F$, every sufficiently late block contains some $U$ with
$F\subseteq V(U)$.

*Keeping track of the deletions.* There is a countable $D\subseteq X$ such
that, for every finite $A\subseteq D$ and every $k$, all
$U\in\mathcal B(A,k)$ satisfy $V(U)\setminus U\subseteq D$.
Start with the empty set and at each step add the deleted points from all
blocks indexed by finite subsets of the current set. Each step adds only
countably many points. The union after countably many steps works because
each of its finite subsets occurs by some finite step.

*Combining the blocks.* List the finite subsets of $D$ as $A_i$ with
repetitions allowed. For the $n$th block take
$$
\bigcup_{i\le n}\mathcal B(A_i,k_n).
$$
Choose $k_n\ge n$ so that the new block misses all earlier blocks.
For each of the finitely many $i\le n$, only finitely many indices are
forbidden by the disjointness for fixed $A_i$.

Given a finite $F\subseteq X$, choose $i$ with $A_i=F\cap D$.
For every sufficiently large $n$, the block $\mathcal B(A_i,k_n)$
contributes a member $U$ with $F\subseteq V(U)$. Since
$V(U)\setminus U\subseteq D$ and $F\cap D\subseteq U$, we have
$F\subseteq U$. $\blacksquare$
