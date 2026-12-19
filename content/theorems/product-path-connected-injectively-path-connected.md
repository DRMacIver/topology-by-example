---
name: Injective paths in a product with one injectively path connected factor
kind: transfer
operator: product
clauses:
  - [~arg1.path-connected, ~arg2.injectively-path-connected, arg2.totally-path-disconnected, result.injectively-path-connected]
  - [~arg2.path-connected, ~arg1.injectively-path-connected, arg1.totally-path-disconnected, result.injectively-path-connected]
status: lean
lean: TopologyByExample.ProductPaths.right
lean_proof: |
  ⟨fun _ _ ↦ by
    by_cases h : TopologyByExample.TotallyPathDisconnectedSpace Y
    · exact Or.inl h
    · exact Or.inr (TopologyByExample.ProductPaths.right h),
   fun _ _ ↦ by
    by_cases h : TopologyByExample.TotallyPathDisconnectedSpace X
    · exact Or.inl h
    · exact Or.inr (TopologyByExample.ProductPaths.left h)⟩
---
## Statement

If one factor of a [product](../operators/product.md) is
[path connected](../properties/path-connected.md) and the other is
[injectively path connected](../properties/injectively-path-connected.md)
and [not totally path disconnected](../properties/totally-path-disconnected.md),
then the product is injectively path connected.

## Proof

Write $X$ for the path connected factor and $Y$ for the injectively
path connected factor admitting a nonconstant path. Take distinct
points $(x,i)$ and $(z,j)$ of $X\times Y$. Choose a path
$\gamma:[0,1]\to X$ from $x$ to $z$.

*Different second coordinates.* If $i\ne j$, pair $\gamma$ with an
injective path from $i$ to $j$. The second coordinate makes the
resulting path injective.

*Equal second coordinates.* Suppose $i=j$, so $x\ne z$. We construct
two paths meeting only at their common endpoint. There is a last
time $u$ at which $\gamma(u)\in\overline{\{x\}}$, since the set of
such times is closed and contains $0$. Choose $w\in Y$ different
from $i$, possible since $Y$ admits a nonconstant path. Let $\eta$
be an injective path from $i$ to $w$.

On the first path take second coordinate $\eta(t)$ and first coordinate
$x$ for $t<1$, changing to $\gamma(u)$ at $t=1$. This is continuous
because every neighbourhood of $\gamma(u)$ contains $x$. On the
second path use
$$
t\longmapsto \bigl(\gamma(u+(1-u)t),\eta(1-t)\bigr).
$$
For $t>0$ its first coordinate differs from $x$. If $u<1$ this follows
from the choice of $u$, and if $u=1$ the first coordinate is always
$z$.

Each path is injective in its second coordinate. The first coordinates
separate the two paths away from the join, and the value $w$ in the
second coordinate occurs only at the join. Thus their concatenation
is injective. Interchanging the coordinates gives the result in the
other order. $\blacksquare$
