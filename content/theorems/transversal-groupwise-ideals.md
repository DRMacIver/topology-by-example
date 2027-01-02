---
name: 'Groupwise density and nonmeagreness of row ideals'
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.rowIdeal.groupwiseDense_iff
---
## Statement

A family $\mathcal G$ of infinite subsets of $\mathbb N$ is
*groupwise dense* if it satisfies both conditions below.

* If $A\in\mathcal G$ and $B$ is infinite with $B\setminus A$
  finite, then $B\in\mathcal G$.
* For every strictly increasing $t:\mathbb N\to\mathbb N$, some
  union of infinitely many of the intervals $[t(n),t(n+1))$
  belongs to $\mathcal G$.

The *groupwise density number* $\mathfrak g$ is the least size of
a collection of groupwise dense families with empty intersection.

Fix a [converging array](alpha-triple-tails.md) $(S_n)$ at $x$.
Choose one of three requirements on a set $A$ and a row $S_n$.
It must contain almost all of $S_n$, meet $S_n$ infinitely or
meet $S_n$ at least once. Let $\mathcal J$ consist of the sets
$K\subseteq\mathbb N$ for which a single set $A$ converging to $x$
meets the chosen requirement for every $n\in K$.

The infinite members of $\mathcal J$ form a groupwise dense family
if and only if $\mathcal J$ is
[nonmeagre](../glossary/meagre-and-nowhere-dense.md) in Cantor space,
identifying a set with its characteristic function.

## Proof

*From nonmeagreness to groupwise density.* The family $\mathcal J$
is hereditary. It is closed under adjoining finitely many indices,
since one can add the corresponding rows to a witness and a finite
union of converging sets still converges to $x$. This gives closure
under infinite almost subsets.

Apply the [finite block criterion](nonmeagre-hereditary-blocks.md)
to the intervals of $t$. Some member of $\mathcal J$ contains
infinitely many of them. Their union is infinite and belongs to
$\mathcal J$ by heredity.

*From groupwise density to nonmeagreness.* Take pairwise disjoint
nonempty finite blocks $F_n\subseteq\mathbb N$. Starting at $t(0)=0$,
choose a block entirely above or at $t(k)$ and put $t(k+1)$ just
beyond its maximum. Only finitely many blocks meet the integers
below $t(k)$, so the choice is always possible. A union of infinitely
many of these intervals contains infinitely many whole blocks.
Groupwise density supplies such a union in $\mathcal J$. The finite
block criterion now gives nonmeagreness. $\blacksquare$

## The size of the first empty intersection

To see that the minimum defining $\mathfrak g$ exists, fix any
infinite $A\subseteq\mathbb N$. The family of infinite $B$ with
$A\setminus B$ infinite is groupwise dense. Closure under infinite
almost subsets follows by removing finitely many exceptions.
Infinitely many intervals of any $t$ meet $A$, so take the union
of every other interval among those meeting $A$. The families for
all $A$ have empty intersection.

Also $\aleph_0<\mathfrak g$. Every groupwise dense family contains
a subset of any given infinite set $H$. Partition $\mathbb N$ into
successive finite intervals each meeting $H$, take an infinite
subunion in the family and intersect it with $H$.

For a nonempty countable collection, list the families with
repetitions if needed. Choose nested infinite sets, the $n$th
belonging to the $n$th family. An increasing sequence with its
$n$th term in the $n$th set has range almost contained in every
chosen set. Its range therefore belongs to every family. For an
empty collection take $\mathbb N$. $\blacksquare$
