---
name: Alexandroff duplicates reflect weight at most the continuum
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.weight-at-most-c, arg1.weight-at-most-c]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.weight_reflect
lean_proof: "fun _ ↦ TopologyByExample.AlexandroffDuplicate.weight_reflect"
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ has [weight at most the continuum](../properties/weight-at-most-c.md), then $X$ has weight at most the continuum.

## Proof

The inner copy of $X$ has the subspace topology. The traces of an ambient basis on this copy form a basis of no larger cardinality. $\blacksquare$
