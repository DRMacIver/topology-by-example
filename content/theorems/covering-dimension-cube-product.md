---
name: A cube times a zero-dimensional space
kind: general
concerns: {properties: [zero-dimensional, finite-dimensional, second-countable, metrizable]}
status: lean
lean: TopologyByExample.MarkedSheets.coveringDimLe_cube
---
## Statement

Let $d$ be a nonnegative integer and $Y$ a
[zero-dimensional](../properties/zero-dimensional.md) space.
Every separable metrizable subspace $X$ of $[0,1]^d\times Y$ has
[covering dimension](../properties/finite-dimensional.md) at most $d$.

## Proof

The $d+1$ sets $T_i=\mathbb Q+i\sqrt{2}$ for $0\le i\le d$ are
pairwise disjoint and dense in the real line. The $d$ coordinates
of any point of the cube miss at least one $T_i$ altogether. Thus
the products
$$
 ([0,1]\setminus T_i)^d\times Y,\qquad 0\le i\le d,
$$
cover the ambient space. Each interval complement has a clopen
base obtained by cutting at points of $T_i$. Hence the products
and their traces on $X$ are zero-dimensional.

Given any finite open cover of $X$, take a
[disjoint open refinement](zero-dimensional-disjoint-neighbourhoods.md)
covering each trace separately. Group all the resulting sets by
their assigned member of the original cover. The unions still
cover $X$, and at each point each trace contributes at most one
index, giving multiplicity at most $d+1$. $\blacksquare$
