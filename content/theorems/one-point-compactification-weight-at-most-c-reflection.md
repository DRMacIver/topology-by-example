---
name: One-point compactifications reflect weight at most the continuum
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.weight-at-most-c, arg1.weight-at-most-c]
status: lean
lean: TopologyByExample.OnePointTransfers.weight_reflect
lean_proof: "fun _ ↦ TopologyByExample.OnePointTransfers.weight_reflect"
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) $X^*$ has [weight at most the continuum](../properties/weight-at-most-c.md), then $X$ has weight at most the continuum.

## Proof

The original copy of $X$ is an open subspace. The traces of an ambient basis on this copy form a basis of no larger cardinality. $\blacksquare$
