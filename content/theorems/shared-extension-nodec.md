---
name: 'The shared extension is nodec iff the original space is discrete'
kind: transfer
operator: shared-extension
clauses:
  - [~result.nodec, arg1.discrete]
  - [~arg1.discrete, result.nodec]
status: lean
lean: TopologyByExample.SharedExtension.nodec_iff
lean_proof: >-
  ⟨TopologyByExample.SharedExtension.nodec_iff.mp,
  TopologyByExample.SharedExtension.nodec_iff.mpr⟩
---
## Statement

The [shared extension](../operators/shared-extension.md) $H(X)$ is
[nodec](../properties/nodec.md) if and only if $X$ is
[discrete](../properties/discrete.md).

## Proof

The original copy of $X$ is closed, and its complement is a
[dense set of isolated points](shared-extension-dense-isolated-points.md).
Apply the [criterion for such closed subspaces](isolated-complement-nodec.md). $\blacksquare$
