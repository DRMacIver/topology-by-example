---
name: 'An open extension is submaximal iff the original space is discrete'
kind: transfer
operator: open-extension
clauses:
  - [~result.submaximal, arg1.discrete]
  - [~arg1.discrete, result.submaximal]
status: lean
lean: TopologyByExample.OpenExtension.submaximal_iff
lean_proof: >-
  ⟨TopologyByExample.OpenExtension.submaximal_iff.mp,
  TopologyByExample.OpenExtension.submaximal_iff.mpr⟩
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$ is
[submaximal](../properties/submaximal.md) if and only if $X$ is
[discrete](../properties/discrete.md).

## Proof

Submaximality [implies $T_{1/2}$](submaximal-implies-t-half.md),
so $X$ [must be discrete](open-extension-t-half.md). Conversely if $X$
is discrete, all old points are isolated. Any dense set must contain
every old point, so it is either the open copy of $X$ or the whole space. $\blacksquare$
