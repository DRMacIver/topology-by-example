---
name: 'The shared extension is submaximal iff the original space is discrete'
kind: transfer
operator: shared-extension
clauses:
  - [~result.submaximal, arg1.discrete]
  - [~arg1.discrete, result.submaximal]
status: lean
lean: TopologyByExample.SharedExtension.submaximal_iff
lean_proof: >-
  ⟨TopologyByExample.SharedExtension.submaximal_iff.mp,
  TopologyByExample.SharedExtension.submaximal_iff.mpr⟩
---
## Statement

The [shared extension](../operators/shared-extension.md) $H(X)$ is
[submaximal](../properties/submaximal.md) if and only if $X$ is
[discrete](../properties/discrete.md).

## Proof

The original copy of $X$ is closed, and its complement is a
[dense set of isolated points](shared-extension-dense-isolated-points.md).
Apply the [criterion for such closed subspaces](isolated-complement-submaximal.md). $\blacksquare$
