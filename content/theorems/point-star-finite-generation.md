---
name: Finite generation of homology in a star forces vanishing on each branch
kind: general
concerns:
  operators: [point-star]
  properties: [finitely-generated-homology, trivial-first-homology]
status: lean
lean: TopologyByExample.PointStar.trivial_of_finite
---
## Statement

For a nonempty space $X$, a commutative ring $R$ and $n>0$, if
$H_n(S(X);R)$ is a finitely generated $R$-module, then $H_n(X;R)=0$.
Here $S(X)$ is the [star of pointed copies](../operators/point-star.md).

## Proof

Take finitely many generators and put their
[compact supports](compact-support-singular-homology.md) together.
Finitely many open spokes cover this compact union, so some branch
misses all the supports. [Retract](point-star-retract.md) onto that
branch. The retraction is constant on each support, so it kills each
generator in positive degree. It also induces a surjection onto
$H_n(X;R)$, which must therefore vanish. $\blacksquare$
