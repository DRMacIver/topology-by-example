---
name: ω-boundedness and products
kind: transfer
operator: product
conditions:
- arg1.nonempty
- arg2.nonempty
rule: iff-all
property: omega-bounded
forward_lean: TopologyByExample.Factors.Product.omegaBounded
status: lean
lean: TopologyByExample.Factors.Product.omega_iff
---
## Statement

Suppose $X$ and $Y$ are nonempty. The [product](../operators/product.md) $X\times Y$ is [ω-bounded](../properties/omega-bounded.md) if and only if both $X$ and $Y$ are ω-bounded. If both factors have the property, their product has it even when a factor is empty.

## Proof

Fix one coordinate to embed the other factor as a subspace. The corresponding coordinate projection retracts the product onto the factor. Let $i$ be an embedding and $r$ a continuous retraction, so $r\circ i$ is the identity. For any countable $A$ in the domain of $i$ we have $$r[\overline{i[A]}]=\overline A.$$ Indeed continuity of $r$ gives inclusion from left to right, and $i[\overline A]\subseteq\overline{i[A]}$ by continuity of $i$. Compactness of the closure upstairs therefore gives compactness of $\overline A$.

Conversely a countable subset of the product has countable projections. Their closures are compact, so the product of these closures is compact. The original closure is a closed subset of this product, hence compact. $\blacksquare$
