---
name: Co-countable extension
arity: 2
lean: TopologyByExample.CocountableExtension {arg1} {arg2}
notation: 'C({arg1}, {arg2})'
phrase: the co-countable extension of {arg1} by {arg2}
---
## Definition

Let $X$ and $N$ be spaces. The **co-countable extension** $C(X,N)$ consists of the points of $X$ and of uncountably many
pairwise disjoint copies of $N$. For each $x\in X$ and each countable ordinal $\alpha$ there is a copy $N_{x,\alpha}$,
which *belongs to* $x$. For each countable ordinal $\alpha$ there is a *free* copy $N_\alpha$. For $W\subseteq X$ the
copies *over* $W$ are the free copies and the copies that belong to points of $W$.

A set $U\subseteq C(X,N)$ is open if

- $U\cap X$ is open in $X$,
- the trace of $U$ on each copy is open in $N$, and
- each $x\in U\cap X$ has an open neighbourhood $W$ in $X$ such that $U$ contains all but countably many of the copies
  over $W$.

In the last condition a copy that is only partly contained in $U$ counts as an exception. The condition passes to unions.
It passes to the intersection of two sets, since one may intersect the neighbourhoods $W$ and unite the two countable sets
of exceptions.

## Notes

*Subspaces.* If $W\subseteq X$ is open, then $W$ together with all copies over $W$ is open. So $X$ carries its original
topology as a subspace. The union of all copies is open, so $X$ is closed. Every copy of $N$ is open and closed and
carries the topology of $N$. If $n_0\in N$, then the map that is the identity on one copy and sends all other points to
the point $n_0$ of this copy is a continuous retraction.

*Countable unions of copies.* The union of any set of copies is open. The union of countably many copies is also closed.

*Compact subsets.* A set $K\subseteq C(X,N)$ is compact if and only if it meets only finitely many copies and its traces
on $X$ and on these copies are compact. Suppose that a compact $K$ meets infinitely many copies. Let $A$ be the union of
countably infinitely many copies that meet $K$. The complement of $A$ and the copies in $A$ form an open cover of $K$
without a finite subcover, which is a contradiction. The traces are compact because $X$ and the copies are closed. The
converse holds because a finite union of compact sets is compact.
