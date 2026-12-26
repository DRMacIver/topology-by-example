---
name: Lefschetz numbers of a product with a rationally acyclic factor
kind: general
concerns:
  operators: [product]
  properties: [compact, cw-complex, rationally-acyclic, fixed-point-property]
status: lean
lean: TopologyByExample.Lefschetz.compactCW_prod
---
## Statement

Let $X,Y$ be compact [CW complexes](../properties/cw-complex.md)
with $Y$ [rationally acyclic](../properties/rationally-acyclic.md).
The set of rational Lefschetz numbers of continuous self-maps of
$X\times Y$ equals the corresponding set for $X$. If every continuous
self-map of $X$ has nonzero Lefschetz number then $X\times Y$ has
the [fixed-point property](../properties/fixed-point-property.md).

## Proof

Let $p:X\times Y\to X$ be projection and choose $y\in Y$.
The section $i(x)=(x,y)$ satisfies $pi=1_X$. On rational homology
the [projection isomorphism](product-of-acyclic-spaces.md) gives
$i_*=p_*^{-1}$ in every degree. Thus for any continuous
$f:X\times Y\to X\times Y$ the map $pfi:X\to X$ induces maps
conjugate to those of $f$. The traces agree degree by degree, so
$L(pfi)=L(f)$. Conversely for any continuous $g:X\to X$ the map
$f=igp$ satisfies $pfi=g$ and hence $L(f)=L(g)$.

The [product is a CW complex](product-cw-complex-locally-compact.md)
and is compact. The Lefschetz fixed-point theorem therefore gives
the assertion about fixed points. $\blacksquare$
