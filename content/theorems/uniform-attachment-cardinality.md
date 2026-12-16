---
name: Cardinality bound inherited from a uniform ultrafilter attachment
kind: transfer
operator: ultrafilter-attachment
clauses: [[~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]]
status: lean
lean: TopologyByExample.UniformAttachment.cardinality_bound
---
## Statement

If the [uniform ultrafilter attachment](../operators/ultrafilter-attachment.md)
$\mathcal U(X)$ has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md),
then so does $X$.

## Proof

The [inclusion](ultrafilter-attachment-closed-base.md) of $X$ in
$\mathcal U(X)$ is injective. $\blacksquare$
