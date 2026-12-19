---
name: Euclidean embeddings for functions on a finite domain
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.finite, ~arg2.embeddable-in-euclidean-space, result.embeddable-in-euclidean-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.euclideanEmbeddable
---
## Statement

If $X$ is [finite](../properties/finite.md) and $Y$
[embeds in Euclidean space](../properties/embeddable-in-euclidean-space.md),
then $C_p(X,Y)$ embeds in Euclidean space.

## Proof

Pointwise convergence gives the subspace topology from $Y^X$.
Restrict a [Euclidean embedding of this finite power](finite-powers-embeddable-in-euclidean-space.md)
to the continuous functions. $\blacksquare$
