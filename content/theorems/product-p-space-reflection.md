---
name: The P-space property reflected by products
kind: transfer
operator: product
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~result.p-space
  - arg1.p-space
- - ~result.p-space
  - arg2.p-space
status: lean
lean: TopologyByExample.Factors.Product.pSpace
lean_proof: ⟨fun _ ↦ (TopologyByExample.Factors.Product.pSpace (X := X) (Y := Y)).1, fun _ ↦ (TopologyByExample.Factors.Product.pSpace
  (X := X) (Y := Y)).2⟩
---
## Statement

Suppose $X$ and $Y$ are nonempty. If the [product](../operators/product.md) $X\times Y$ is [a P-space](../properties/p-space.md), then both $X$ and $Y$ are P-spaces.

## Proof

Fix one coordinate to embed the other factor as a subspace. Every countable intersection of open sets of the copy is the restriction of a countable intersection of ambient open sets, hence is open in the copy. $\blacksquare$
