---
name: Closed points reflected by products
kind: transfer
operator: product
clauses:
- - ~result.has-closed-point
  - arg1.has-closed-point
- - ~result.has-closed-point
  - arg2.has-closed-point
status: lean
lean: TopologyByExample.Factors.Product.closedPoint
lean_proof: ⟨fun _ ↦ (TopologyByExample.Factors.Product.closedPoint (X := X) (Y := Y)).1, fun _ ↦ (TopologyByExample.Factors.Product.closedPoint
  (X := X) (Y := Y)).2⟩
---
## Statement

If the [product](../operators/product.md) $X\times Y$ has [a closed point](../properties/has-closed-point.md), then both $X$ and $Y$ have a closed point.

## Proof

Let $\{(x,y)\}$ be closed in the product. Pulling it back along $a\mapsto(a,y)$ and $b\mapsto(x,b)$ gives the closed singletons $\{x\}$ and $\{y\}$. $\blacksquare$
