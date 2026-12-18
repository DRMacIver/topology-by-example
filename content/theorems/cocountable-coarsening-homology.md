---
name: Singular homology of a cocountable coarsening
kind: general
concerns:
  operators: [cocountable-coarsening]
  properties: [compact, metrizable, acyclic, rationally-acyclic, trivial-first-homology, torsion-free-homology, finitely-generated-homology, euler-characteristic-zero]
status: lean
lean: TopologyByExample.CocountableAt.homEquiv
---
## Statement

Let $X$ be [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md). For every commutative ring
$R$ and every $n\ge 0$, the identity to the
[cocountable coarsening](../operators/cocountable-coarsening.md)
induces an isomorphism
$$H_n(X;R)\cong H_n(\mathcal{C}(X);R)$$
of singular homology modules.

## Proof

The standard simplices are metrizable, hence sequential. They give
[the same continuous maps](cocountable-coarsening-maps.md) into both
spaces. The identity on singular simplices commutes with restriction
to faces and with degeneracies, so identifies the chain complexes over $R$. $\blacksquare$
