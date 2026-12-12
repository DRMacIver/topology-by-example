---
name: Countable dispersion sets reflected by products
kind: transfer
operator: product
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~result.has-countable-dispersion-set
  - arg1.has-countable-dispersion-set
- - ~result.has-countable-dispersion-set
  - arg2.has-countable-dispersion-set
status: lean
lean: TopologyByExample.Factors.Product.dispersionSet
lean_proof: ⟨fun _ ↦ (TopologyByExample.Factors.Product.dispersionSet (X := X) (Y := Y)).1, fun _ ↦ (TopologyByExample.Factors.Product.dispersionSet
  (X := X) (Y := Y)).2⟩
---
## Statement

Suppose $X$ and $Y$ are nonempty. If the [product](../operators/product.md) $X\times Y$ has [a countable dispersion set](../properties/has-countable-dispersion-set.md), then both $X$ and $Y$ have a countable dispersion set.

## Proof

Fix one coordinate to embed the other factor as a subspace. Intersect the countable dispersion set with that copy. Its complement in the copy lies in the totally disconnected complement of the original set, so is totally disconnected. $\blacksquare$
