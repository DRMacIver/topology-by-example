---
name: 'Rothberger’s theorem on the pseudo-intersection and tower numbers at $\aleph_1$'
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.pseudoIntersectionNumber_eq_aleph_one_iff_towerNumber_eq
references:
  - source: malliaris-shelah-2015-cofinality
    locator: '§1, p. 2, discussion preceding Problem 1'
    note: 'Attribution of the implication from the pseudo-intersection number to the tower number.'
---
## Statement

The [pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md) $\mathfrak p$ equals $\aleph_1$ if and only if the [tower number](../axioms/tower-number-aleph-one.md) $\mathfrak t$ equals $\aleph_1$.

## Proof

*From a tower to a family.* A tower has the strong finite intersection property, so $\mathfrak p\le\mathfrak t$. Every countable family with that property has an infinite pseudo-intersection, obtained by choosing successively larger points from the first $n$ sets. Hence $\mathfrak t=\aleph_1$ gives $\mathfrak p=\aleph_1$.

*From a family to a tower.* Suppose $\mathfrak p=\aleph_1<\mathfrak t$. We first show that any $\omega_1$ functions $f_\alpha:\mathbb N\to\mathbb N$ have a common eventual upper bound. Recursively build a strictly almost decreasing sequence of infinite sets $B_\alpha$. At step $\alpha$ take an infinite pseudo-intersection of the countably many preceding sets, starting with $\mathbb N$ at step zero. Thin it to $B_\alpha$ so that infinitely many points are omitted and the $n$th point exceeds $\max_{i\le 2n} f_\alpha(i)$. Since $\mathfrak t>\aleph_1$, the whole sequence has an infinite pseudo-intersection $B$. For each $\alpha$, if $k=|B\setminus B_\alpha|$, the $n$th point of $B$ is at least the $(n-k)$th point of $B_\alpha$ for $n\ge k$, numbering from zero. For $n\ge 2k$ it therefore exceeds $f_\alpha(n)$.

Choose a family $\mathcal F=\{F_\alpha:\alpha<\omega_1\}$ with the strong finite intersection property and no infinite pseudo-intersection. Call a set *positive* if it meets every finite intersection from $\mathcal F$ infinitely often. We build a strictly almost decreasing sequence of positive sets $T_\alpha\subseteq F_\alpha$.

At step $\alpha$ let $D_n$ be the intersection of the first $n$ predecessors in an enumeration of the preceding sets, using all of them once a finite list runs out. Each $D_n$ is positive, since the last set in ordinal order is almost contained in the others. For each finite intersection $H$ from $\mathcal F$, let $f_H(n)$ be the least point of $D_n\cap H$ above $n$. There are at most $\aleph_1$ such functions. Take a common eventual upper bound $g$. Then
$$
A=\bigcup_n \bigl(D_n\cap(n,g(n)]\bigr)
$$
is positive and almost contained in every predecessor. Some $F\in\mathcal F$ misses infinitely many points of $A$, since $A$ cannot be a pseudo-intersection of $\mathcal F$. Put $T_\alpha=A\cap F\cap F_\alpha$. This preserves positivity and makes the almost decrease strict at every predecessor.

An infinite pseudo-intersection of the resulting sequence would also be an infinite pseudo-intersection of $\mathcal F$, since $T_\alpha\subseteq F_\alpha$ for each $\alpha$. We have produced a tower of length $\omega_1$, contradicting $\mathfrak t>\aleph_1$. $\blacksquare$
