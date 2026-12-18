---
name: Singular homology classes have separable support
kind: general
concerns:
  properties: [separable, acyclic, rationally-acyclic]
status: lean
lean: TopologyByExample.CocountableCopies.separable_support
---
## Statement

For every class in $H_n(X;R)$ with coefficients in a commutative ring $R$
there is a [separable](../properties/separable.md) subspace $S$ of $X$
such that the class lies in the image of $H_n(S;R)\to H_n(X;R)$.

## Proof

Represent the class by a cycle and let $S$ be the union of the images
of its finitely many simplices. As a finite union of continuous images
of separable spaces, $S$ is separable. View the same chain in $S$.
Its boundary is still zero, since inclusion induces an injection on
chains, sending distinct singular simplices to distinct simplices.
$\blacksquare$
