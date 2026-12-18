---
name: Compact generation passes from a nonempty product to its factors
kind: transfer
operator: product
lean_universe: shared
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.k2-space, arg1.k2-space]
  - [~result.k2-space, arg2.k2-space]
status: lean
lean: TopologyByExample.QuotientTests.generated_factors
lean_proof: "⟨fun h ↦ (TopologyByExample.QuotientTests.generated_factors h).1, fun h ↦ (TopologyByExample.QuotientTests.generated_factors h).2⟩"
---
## Statement

If the [product](../operators/product.md) $X\times Y$ is nonempty
and [compactly generated](../properties/k2-space.md), then both factors are compactly generated.

## Proof

Suppose that $q:E\to B$ is a quotient map and $E$ is compactly generated.
Let $A\subseteq B$ have closed inverse image under every continuous map
from a compact Hausdorff space. Composing such maps into $E$ with $q$
shows that $q^{-1}(A)$ passes the same test in $E$. Thus $q^{-1}(A)$
is closed, so $A$ is closed by the quotient topology.

Both projections from a nonempty product are continuous open surjections,
so the quotient argument applies to each of them. $\blacksquare$
