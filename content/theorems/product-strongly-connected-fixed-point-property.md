---
name: Fixed points in a product of a strongly connected and a functionally Hausdorff space
kind: transfer
operator: product
clauses:
  - [~arg1.fixed-point-property, ~arg2.fixed-point-property, ~arg1.strongly-connected, ~arg2.functionally-hausdorff, result.fixed-point-property]
  - [~arg1.fixed-point-property, ~arg2.fixed-point-property, ~arg2.strongly-connected, ~arg1.functionally-hausdorff, result.fixed-point-property]
status: lean
lean: TopologyByExample.ProductPaths.fixed
lean_proof: >-
  ⟨fun _ _ _ _ ↦ TopologyByExample.ProductPaths.fixed,
  fun _ _ _ _ ↦ TopologyByExample.ProductPaths.fixed_swap⟩
---
## Statement

If both factors have the [fixed-point property](../properties/fixed-point-property.md),
one is [strongly connected](../properties/strongly-connected.md) and
the other is [functionally Hausdorff](../properties/functionally-hausdorff.md),
then their [product](../operators/product.md) has the fixed-point property.

## Proof

Write $X$ for the strongly connected factor and $Y$ for the functionally
Hausdorff factor. Every continuous map $X\to Y$ is constant. Otherwise,
composing with a continuous real function separating two image points
would give a nonconstant continuous real function on $X$.

Let $f=(f_1,f_2)$ be a continuous self-map of $X\times Y$. For each
$y\in Y$ the map $x\mapsto f_2(x,y)$ is constant. Choose $x_0\in X$,
possible since the identity on $X$ has a fixed point. The map
$y\mapsto f_2(x_0,y)$ has a fixed point $b$, so $f_2(x,b)=b$ for
every $x\in X$. Choose a fixed point $a$ of $x\mapsto f_1(x,b)$.
Then $f(a,b)=(a,b)$. Interchanging the two coordinates gives the
result in the other order. $\blacksquare$
