---
name: 'Crossings by disjoint subcontinua in each composant'
kind: general
concerns:
  properties: [continuum-space, connected]
status: lean
lean: TopologyByExample.PlanarLipschitz.disjoint_crossings
---
## Statement

Let $X$ be a nondegenerate [indecomposable](indecomposable-subcontinua-nowhere-dense.md)
[continuum](../properties/continuum-space.md). For any two nonempty
open sets $U,V$ there is a family of pairwise disjoint nonempty
subcontinua indexed by the [composants](composants-dense.md) of
$X$, each meeting $U$ and $V$.

## Proof

Each composant is [dense](composants-dense.md). In each choose
a point $x$ of $U$ and a point $y$ of $V$. Since
[intersecting composants coincide](indecomposable-composants-disjoint.md),
the chosen composant is the composant of $x$. By definition some
proper subcontinuum contains both $x$ and $y$. Choose one such
subcontinuum. It lies in that composant, so the choices for
different composants are disjoint. $\blacksquare$
