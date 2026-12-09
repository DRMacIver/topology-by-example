---
name: The product of two CW-complexes with a locally compact factor is a CW-complex
kind: transfer
operator: product
clauses:
  - [~arg1.cw-complex, ~arg2.cw-complex, ~arg1.locally-compact, result.cw-complex]
  - [~arg1.cw-complex, ~arg2.cw-complex, ~arg2.locally-compact, result.cw-complex]
status: lean
lean: TopologyByExample.CWComplexes.prod_cwComplex_of_locallyCompact_left
lean_proof: "⟨fun hX hY hLC ↦ @TopologyByExample.CWComplexes.prod_cwComplex_of_locallyCompact_left _ _ _ _ hX hY hLC, fun hX hY hLC ↦ @TopologyByExample.CWComplexes.prod_cwComplex_of_locallyCompact_right _ _ _ _ hX hY hLC⟩"
---
## Statement

If $X$ and $Y$ are [CW-complexes](../properties/cw-complex.md) and at least one of $X$ or $Y$ is [locally compact](../properties/locally-compact.md), then the [product](../operators/product.md) $X \times Y$ is a CW-complex.

## Proof

Using the max-norm identification of the closed unit cube $[-1, 1]^{m+n}$ with $[-1, 1]^m \times [-1, 1]^n$, the products of open cells of $X$ and $Y$ form a cell partition of $X \times Y$ satisfying closure-finiteness. Local compactness of one factor ensures that the product topology agrees with the weak topology determined by the product closed cells, because every compact neighbourhood in the locally compact factor meets only finitely many cells. $\blacksquare$
