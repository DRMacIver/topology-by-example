---
name: 'The private extension is nodec iff the original space is discrete'
kind: transfer
operator: private-extension
clauses:
  - [~result.nodec, arg1.discrete]
  - [~arg1.discrete, result.nodec]
status: lean
lean: TopologyByExample.PrivateExtension.nodec_iff
lean_proof: >-
  ⟨TopologyByExample.PrivateExtension.nodec_iff.mp,
  TopologyByExample.PrivateExtension.nodec_iff.mpr⟩
---
## Statement

The [private extension](../operators/private-extension.md) $P(X)$ is
[nodec](../properties/nodec.md) if and only if $X$ is
[discrete](../properties/discrete.md).

## Proof

The original copy of $X$ is closed, and its complement is a
[dense set of isolated points](private-extension-dense-isolated-points.md).
Apply the [criterion for such closed subspaces](isolated-complement-nodec.md). $\blacksquare$
