---
name: 'Degree-zero homology from continuum many connected components'
kind: general
concerns: {properties: [second-countable, t0, finitely-generated-homology]}
status: lean
lean: TopologyByExample.rank_singularHomology_zero_of_cantor_components
---
## Statement

Let $X$ be second countable and $T_0$. Suppose the set of connected
components admits an injection *from* $\{0,1\}^{\mathbb N}$. For every
nonzero commutative ring $R$ the module $H_0(X;R)$ has rank continuum.

## Proof

The set of path components maps onto the set of connected components.
On the other hand $X$ has at most continuum many points, since a point
is determined by the members of a countable base containing it.
So there are exactly continuum many path components.

The free module on the points modulo the boundaries of singular
one-simplices identifies precisely the generators belonging to the
same path component. Hence the path components form a basis of $H_0$. $\blacksquare$
