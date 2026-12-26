---
name: 'The private sequence extension is submaximal iff the original space is discrete'
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~result.submaximal, arg1.discrete]
  - [~arg1.discrete, result.submaximal]
status: lean
lean: TopologyByExample.FiniteLeafExtension.submaximal_iff
lean_proof: >-
  ⟨TopologyByExample.FiniteLeafExtension.submaximal_iff.mp,
  TopologyByExample.FiniteLeafExtension.submaximal_iff.mpr⟩
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md) $L(X)$ is
[submaximal](../properties/submaximal.md) if and only if $X$ is
[discrete](../properties/discrete.md).

## Proof

The original copy of $X$ is closed, and its complement is a
[dense set of isolated points](finite-leaf-extension-dense-isolated-points.md).
Apply the [criterion for such closed subspaces](isolated-complement-submaximal.md). $\blacksquare$
