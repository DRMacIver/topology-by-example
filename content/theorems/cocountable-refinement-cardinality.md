---
name: 'Cardinality of a cocountable refinement'
kind: transfer
operator: cocountable-refinement
clauses:
  - [~arg1.cardinality-aleph-one, result.cardinality-aleph-one]
  - [~result.cardinality-aleph-one, arg1.cardinality-aleph-one]
  - [~arg1.cardinality-c, result.cardinality-c]
  - [~result.cardinality-c, arg1.cardinality-c]
  - [~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~result.cardinality-2-to-c, arg1.cardinality-2-to-c]
  - [~arg1.cardinality-less-than-c, result.cardinality-less-than-c]
  - [~result.cardinality-less-than-c, arg1.cardinality-less-than-c]
  - [~arg1.cardinality-at-most-c, result.cardinality-at-most-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
  - [~arg1.cardinality-less-than-2-to-c, result.cardinality-less-than-2-to-c]
  - [~result.cardinality-less-than-2-to-c, arg1.cardinality-less-than-2-to-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.CocountableRefinement.cardinality
lean_proof: >-
  by simp [TopologyByExample.CocountableRefinement.cardinality]
---
## Statement

A space $X$ and its
[cocountable refinement](../operators/cocountable-refinement.md)
have the same cardinality. In particular they agree on equality
to [$\aleph_1$](../properties/cardinality-aleph-one.md), and on
comparisons with [the continuum](../properties/cardinality-c.md)
and [$2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

The identity map is a bijection. $\blacksquare$
