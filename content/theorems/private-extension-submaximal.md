---
name: 'The private extension is submaximal iff the original space is discrete'
kind: transfer
operator: private-extension
clauses:
  - [~result.submaximal, arg1.discrete]
  - [~arg1.discrete, result.submaximal]
status: lean
lean: TopologyByExample.PrivateExtension.submaximal_iff
lean_proof: >-
  ⟨TopologyByExample.PrivateExtension.submaximal_iff.mp,
  TopologyByExample.PrivateExtension.submaximal_iff.mpr⟩
---
## Statement

The [private extension](../operators/private-extension.md) $P(X)$ is
[submaximal](../properties/submaximal.md) if and only if $X$ is
[discrete](../properties/discrete.md).

## Proof

The original copy of $X$ is closed, and its complement is a
[dense set of isolated points](private-extension-dense-isolated-points.md).
Apply the [criterion for such closed subspaces](isolated-complement-submaximal.md). $\blacksquare$
