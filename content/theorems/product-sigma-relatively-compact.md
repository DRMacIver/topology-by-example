---
name: Products of σ-relatively compact spaces
kind: transfer
operator: product
clauses:
  - [~arg1.sigma-relatively-compact, ~arg2.sigma-relatively-compact, result.sigma-relatively-compact]
lean_proof: >-
  fun h k ↦ @TopologyByExample.CoverGames.SigmaRelative.prod X Y _ _ h k
status: lean
lean: TopologyByExample.CoverGames.SigmaRelative.prod
---
## Statement

The [product](../operators/product.md) of two [σ-relatively compact](../properties/sigma-relatively-compact.md) spaces
is σ-relatively compact.

## Proof

The product of two relatively compact sets is relatively compact.
Indeed, an ultrafilter containing this product projects to ultrafilters
containing the two sets. Each has a limit by the
[ultrafilter criterion](relative-compactness-ultrafilters.md), so
the original ultrafilter converges to the pair of these limits.
Now take all products of members of countable covers by relatively
compact sets. They form a countable cover of the product. $\blacksquare$
