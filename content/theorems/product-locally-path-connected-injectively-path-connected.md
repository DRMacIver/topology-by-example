---
name: Local injective path connectedness from one factor without isolated points
kind: transfer
operator: product
clauses:
  - [~arg1.locally-path-connected, ~arg2.locally-injectively-path-connected, arg2.has-isolated-point, result.locally-injectively-path-connected]
  - [~arg2.locally-path-connected, ~arg1.locally-injectively-path-connected, arg1.has-isolated-point, result.locally-injectively-path-connected]
status: lean
lean: TopologyByExample.ProductPaths.local_right
lean_proof: |
  ⟨fun hx hy ↦ by
    by_cases h : TopologyByExample.HasIsolatedPoint Y
    · exact Or.inl h
    · exact Or.inr (@TopologyByExample.ProductPaths.local_right X Y _ _ hx hy h),
   fun hy hx ↦ by
    by_cases h : TopologyByExample.HasIsolatedPoint X
    · exact Or.inl h
    · exact Or.inr (@TopologyByExample.ProductPaths.local_left X Y _ _ hy hx h)⟩
---
## Statement

If one factor is [locally path connected](../properties/locally-path-connected.md)
and the other is
[locally injectively path connected](../properties/locally-injectively-path-connected.md)
and has [no isolated points](../properties/has-isolated-point.md), then
their [product](../operators/product.md) is locally injectively path connected.

## Proof

Write $X$ for the first factor and $Y$ for the one without isolated points.
Given a neighbourhood of $(x,y)$, choose an open rectangle $A \times B$
about $(x,y)$ inside it. Take an
[open path connected neighbourhood](../properties/locally-path-connected.md)
$U \subseteq A$ of $x$ and an open injectively path connected
neighbourhood $V \subseteq B$ of $y$.

Since $y$ is not isolated, $V$ contains a second point. An injective
path from $y$ to that point gives a nonconstant path in $V$. Hence
[$U \times V$ is injectively path connected](product-path-connected-injectively-path-connected.md).
These open rectangles form the required neighbourhood base.
The homeomorphism $(x,y) \mapsto (y,x)$ gives the assertion in the
other order. $\blacksquare$
