---
name: 'The generic comparison table has a value at every coordinate'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.System.total
---
## Statement

Let $M$ be a transitive model of ZFC, $\kappa=\omega_2^M$ and
$e:\kappa\times\omega\to\kappa$ a map in $M$.
Let $G$ be a [generic filter](../glossary/forcing.md) over $M$
for the [comparison forcing](alpha-bounds-forcing.md) $P(e)$.

For every $x,y<\kappa$ and $r<\omega$ there are $a<\omega$ and
$p\in G$ with $p(x,y,r)=a$.

## Proof

Fix the coordinate. Conditions assigning a value there form a set
in $M$. To see that this set is dense, start with a condition
missing the entry and adjoin just one value.

* For a test, use $0$. No upper bound is smaller.
* For an upper bound, use a natural number larger than every
  existing test value. There are only finitely many to consider.
* For a delay $D(x,y)$, use $j+1$ if $e_x(j)=y$ for some $j$,
  choosing any such occurrence. Use $0$ if $y\notin L_x$.
  This respects the list and leaves all existing witnesses for
  reversed comparisons in place.
* At any unrestricted coordinate use $0$.

In each case we get a condition extending the original one.
Genericity now gives the required entry. $\blacksquare$

Two members of $G$ agree wherever both are defined, since a
common extension in $G$ is single-valued. Thus $\bigcup G$ is
a function. In any transitive model $W$ of ZFC with $M\subseteq W$
and $G\in W$, its restrictions to the three kinds of entries give
functions
$$
 T,U:\kappa\times\omega\to\omega,\qquad
 D:\kappa\times\kappa\to\omega
$$
by union and separation.
