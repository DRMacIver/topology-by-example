---
name: A cardinality bound reflected by the Katětov extension
kind: transfer
operator: katetov-extension
clauses:
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.KatetovExtension.reflect_cardinality
---
## Statement

If the [Katětov extension](../operators/katetov-extension.md) of $X$
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md),
then so does $X$.

## Proof

The [embedding](katetov-extension-embedding.md) of $X$ in its
extension is injective. $\blacksquare$
