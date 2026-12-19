---
name: Top singular homology of a coarsened sphere
kind: general
concerns:
  operators: [cocountable-coarsening]
  properties: [acyclic, rationally-acyclic, dim-at-most-one]
status: lean
lean: TopologyByExample.CocountableAt.sphereHomology
---
## Statement

Let $d\ge1$ and let $Y$ be the [cocountable coarsening](../operators/cocountable-coarsening.md)
of the unit sphere $S^d$ at any point. For every commutative
ring $R$ there is an isomorphism $H_d(Y;R)\cong R$ of $R$-modules.

## Proof

In the ordinary sphere the complements of two opposite poles
are contractible and their intersection deformation retracts
to the equator. Reduced Mayer–Vietoris identifies degree-$d$
homology with reduced homology in degree $d-1$ of the equator.
Iteration gives $\widetilde H_0(S^0;R)\cong R$.
Since the [convergent sequences and limits are unchanged](cocountable-coarsening-sequential-input.md),
the [singular homology is preserved](sequential-equivalence-singular-homology.md). $\blacksquare$
