---
name: 'The private sequence extension is nodec iff the original space is discrete'
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~result.nodec, arg1.discrete]
  - [~arg1.discrete, result.nodec]
status: lean
lean: TopologyByExample.FiniteLeafExtension.nodec_iff
lean_proof: >-
  ⟨TopologyByExample.FiniteLeafExtension.nodec_iff.mp,
  TopologyByExample.FiniteLeafExtension.nodec_iff.mpr⟩
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md) $L(X)$ is
[nodec](../properties/nodec.md) if and only if $X$ is
[discrete](../properties/discrete.md).

## Proof

The original copy of $X$ is closed, and its complement is a
[dense set of isolated points](finite-leaf-extension-dense-isolated-points.md).
Apply the [criterion for such closed subspaces](isolated-complement-nodec.md). $\blacksquare$
