---
name: Spaces of countable extent with a $G_\delta$ diagonal have at most continuum many points
kind: implication
hypotheses: [countable-extent, gdelta-diagonal]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.DiagonalExtent.bound
---
## Statement

A space of [countable extent](../properties/countable-extent.md) with
a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md) has
[cardinality at most continuum](../properties/cardinality-at-most-c.md).

## Proof

Suppose $X$ is nonempty. Write the diagonal as the intersection of
symmetric open sets $W_n$ in $X^2$, and put
$B_n(x)=\{y:(x,y)\in W_n\}$. Every point has a neighbourhood whose
square lies in $W_n$. Thus each subset whose distinct points are
pairwise outside $W_n$ is countable. Indeed, each such neighbourhood
meets the subset in at most one point. As points are closed, there
is no accumulation point.

Choose a nonempty set $H$ of size at most $\mathfrak c$ such that
every countable family of sets $B_n(x)$ with centres $x\in H$ that
covers $H$ covers $X$. To do this, start with one point and at each
successor stage adjoin one missed point for every countable family
with available centres that fails to cover $X$. Take unions at limits.
Through $\omega_1$ stages the size stays at most $\mathfrak c$, since
$\mathfrak c^{\aleph_0}=\mathfrak c$. Every countable set of final
centres occurs before a single stage, so the union works.

If $p\notin H$, for each $n$ let $D_n$ be a maximal subset of
$\{x\in H:p\notin B_n(x)\}$ whose distinct points are pairwise outside
$W_n$. Such a set exists by taking unions along chains, and it is
countable. Maximality ensures that $B_n(x)$ for $x\in D_n$ cover the
whole set of eligible centres. Every point of $H$ is eligible for some
$n$, so we have a countable cover of $H$ missing $p$, a contradiction.
$\blacksquare$
