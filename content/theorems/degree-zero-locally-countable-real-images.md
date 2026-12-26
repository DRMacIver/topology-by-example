---
name: Degree-zero homology and real images of locally countable spaces
kind: general
concerns:
  properties: [locally-countable, basically-disconnected, finitely-generated-homology, euler-characteristic-zero]
status: lean
lean: TopologyByExample.DegreeZeroHomology.finite_range
---
## Statement

Let $X$ be [locally countable](../properties/locally-countable.md).
If $H_0(X;R)$ is finitely generated over a nonzero commutative ring $R$,
every continuous function $f\colon X\to\mathbb R$ has finite image.

## Proof

The image of any path is compact, so finitely many countable
neighbourhoods cover it. Its image under $f$ is therefore a countable
connected subset of $\mathbb R$, hence a singleton.

Thus $f$ is constant on each path component. There are only finitely
many path components since they freely generate $H_0(X;R)$.
$\blacksquare$
