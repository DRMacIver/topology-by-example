---
name: Countable dimensionality of chain extensions
kind: transfer
operator: chain-extension
clauses:
  - [~result.countable-dimensional, arg1.countable-dimensional]
  - [~arg1.countable-dimensional, result.countable-dimensional]
status: lean
lean: TopologyByExample.ChainExtension.countableDimensional_iff
lean_proof: >-
  ⟨TopologyByExample.ChainExtension.countableDimensional_iff.mp,
  TopologyByExample.ChainExtension.countableDimensional_iff.mpr⟩
---
## Statement

The [chain extension](../operators/chain-extension.md) $C(X)$ of $X$ is
[countable-dimensional](../properties/countable-dimensional.md) if and only if $X$ is.

## Proof

If $X$ is empty or is not separable, then $C(X)=X$ and there is nothing to
prove. Suppose that $X$ is nonempty and separable. If $C(X)$ is
countable-dimensional, so is its subspace $X$, since
[countable dimensionality passes to subspaces](subspace-countable-dimensional.md).
Conversely, let $X$ be a countable union of zero-dimensional subspaces. They are also
subspaces of $C(X)$. The remaining points of $C(X)$ lie in the chains, so there are countably many
of them, and each forms a zero-dimensional subspace. Together these subspaces cover $C(X)$. $\blacksquare$
