---
name: Products of path connected and totally path disconnected spaces
kind: transfer
operator: product
conditions: [arg1.nonempty]
clauses:
  - [~arg1.path-connected, ~arg2.totally-path-disconnected, ~arg1.fixed-point-property, ~arg2.fixed-point-property, result.fixed-point-property]
  - [~arg1.path-connected, ~arg2.totally-path-disconnected, ~arg2.nondegenerate, ~arg2.rigid, ~result.homogeneous]
exchange: true
status: lean
lean: TopologyByExample.FixedPointProducts.fixedPoint_prod
lean_proof: "⟨fun _ _ h k ↦ TopologyByExample.FixedPointProducts.fixedPoint_prod h k, fun _ _ _ h ↦ TopologyByExample.FixedPointProducts.not_homogeneous_prod h⟩"
---
## Statement

Let $X$ be a nonempty [path connected](../properties/path-connected.md) space and $Y$ a [totally
path disconnected](../properties/totally-path-disconnected.md) space. If both have the [fixed-point
property](../properties/fixed-point-property.md), so does their [product](../operators/product.md)
$X\times Y$. If $Y$ is [rigid](../properties/rigid.md) and has [at least two
points](../properties/nondegenerate.md), then $X\times Y$ is not
[homogeneous](../properties/homogeneous.md).

The same holds with the two factors exchanged.

## Proof

Let $f\colon X\times Y\to X\times Y$ be continuous and write $f=(f_1,f_2)$. For fixed $y$ any two
points of $X\times\{y\}$ are joined by a path, and $f_2$ is constant along it since paths in $Y$ are
constant. So $f_2(x,y)=g(y)$ for a map $g\colon Y\to Y$, which is continuous because
$g(y)=f_2(x_0,y)$ for any fixed $x_0\in X$.

*Fixed points.* If both spaces have the fixed-point property, choose $y$ with $g(y)=y$, and then $x$
with $f_1(x,y)=x$. The point $(x,y)$ is fixed by $f$.

*Homogeneity.* If $f$ is a homeomorphism, the map obtained in the same way from $f^{-1}$ is inverse
to $g$. So $g$ is a homeomorphism of $Y$, and it is the identity if $Y$ is rigid. In that case every
homeomorphism of $X\times Y$ preserves the second coordinate. For distinct $y,z\in Y$ and $x\in X$,
none takes $(x,y)$ to $(x,z)$.

Exchanging the two factors changes the product only by a homeomorphism, which gives the same for the
other order. $\blacksquare$
