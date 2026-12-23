---
name: Private co-countable extension
arity: 2
lean: TopologyByExample.PrivateCocountableExtension {arg1} {arg2}
notation: 'P({arg1}, {arg2})'
phrase: the private co-countable extension of {arg1} by {arg2}
---
## Definition

Let $X$ and $N$ be spaces. The **private co-countable extension** $P(X,N)$ consists of the points of $X$ and of
pairwise disjoint copies $N_{x,\alpha}$ of $N$, one for each $x\in X$ and each countable ordinal $\alpha$. The copy
$N_{x,\alpha}$ *belongs to* $x$. For $W\subseteq X$ the copies *over* $W$ are the copies that belong to points of $W$.

A set $U\subseteq P(X,N)$ is open if

- $U\cap X$ is open in $X$,
- the trace of $U$ on each copy is open in $N$, and
- each $x\in U\cap X$ has an open neighbourhood $W$ in $X$ such that $U$ contains all but countably many of the copies
  over $W$.

In the last condition a copy that is only partly contained in $U$ counts as an exception. The condition passes to
unions. It passes to the intersection of two sets, since one may intersect the neighbourhoods $W$ and unite the two
countable sets of exceptions.

## Notes

*The larger extension.* The [co-countable extension](cocountable-extension.md) $C(X,N)$ has in addition uncountably
many free copies of $N$, which do not belong to a point of $X$. The union of the free copies is open in $C(X,N)$, and
$P(X,N)$ is its complement with the subspace topology. Indeed, the trace on $P(X,N)$ of an open subset of $C(X,N)$ is
open in $P(X,N)$. Conversely, the union of an open subset of $P(X,N)$ and all free copies is open in $C(X,N)$. So
$P(X,N)$ is a closed subspace of $C(X,N)$.

*The projection.* Let $\pi\colon P(X,N)\to X$ be the identity on $X$ and map each copy to the point to which it
belongs. If $W\subseteq X$ is open, then $\pi^{-1}(W)$ consists of $W$ and all copies over $W$, so it is open. Hence
$\pi$ is a continuous retraction onto $X$, and $X$ carries its original topology as a subspace.

*Copies.* The union of any set of copies is open, so $X$ is closed. The union of countably many copies is also closed.
In particular, every copy of $N$ is open and closed, and it carries the topology of $N$. If $n_0\in N$, then the map
that is the identity on one copy and sends all other points to the point $n_0$ of this copy is a continuous
retraction. If $U$ is open and $x\in U\cap X$, then $U$ contains all but countably many of the copies that belong to
$x$.

*Compact subsets.* A compact set $K\subseteq P(X,N)$ meets only finitely many copies. Otherwise let $A$ be the union
of countably infinitely many copies that meet $K$. The complement of $A$ and the copies in $A$ form an open cover of
$K$ without a finite subcover, which is a contradiction.
