---
name: 'Small $\omega$-hitting subfamilies give a splitting family of size $\aleph_1$'
kind: general
status: lean
lean: TopologyByExample.Forcing.splitting_of_small_hitting
---
## Statement

Suppose every [$\omega$-hitting family](../axioms/laver-principles.md)
of infinite subsets of $\mathbb N$ has an $\omega$-hitting
subfamily of size at most $\aleph_1$. Then the
[splitting number](bounding-dominating-splitting-numbers.md)
satisfies $\mathfrak s=\aleph_1$.

## Proof

*Hitting by graphs.* Identify $\mathbb N$ with
$\mathbb N\times\{0,1\}$ by a bijection. The graphs of all
functions $f:\mathbb N\to\{0,1\}$ form an $\omega$-hitting family
on this set. Indeed, given infinite sets $A_i$ in the product,
visit each $i$ infinitely often in a sequence of steps. At a
visit to $i$ choose $(n,b)\in A_i$ with $n$ unused and put
$f(n)=b$. Each $A_i$ projects onto an infinite set, so the
finitely many previous choices never prevent this. Put zero at
all remaining positions. The graph meets every $A_i$ infinitely.

*Splitting by the selected graphs.* Use the hypothesis to retain
at most $\aleph_1$ graphs still forming an $\omega$-hitting family.
For each retained graph take the set $B_f=\{n\mid f(n)=1\}$.
Given an infinite $A\subseteq\mathbb N$, apply the hitting
condition to the sequence alternating $A\times\{0\}$ and
$A\times\{1\}$. One graph meets both infinitely, so $B_f$
splits $A$. Thus $\mathfrak s\le\aleph_1$, and
[every splitting family is uncountable](bounding-dominating-splitting-numbers.md).
$\blacksquare$
