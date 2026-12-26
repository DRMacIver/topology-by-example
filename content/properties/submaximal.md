---
name: Submaximal
role: secondary
counted: false
lean: (TopologyByExample.SubmaximalSpace X)
lean_invariant: TopologyByExample.SubmaximalSpace.invariant
forms:
  adjective: submaximal
  predicate: is submaximal
  negation: is not submaximal
  plural: are submaximal
  plural_negation: are not submaximal
---
## Definition

A space $X$ is **submaximal** if every dense subset is open.

Equivalently, every subset of $X$ with empty interior is closed.
Indeed, a set has empty interior exactly when its complement is dense.

## Motivation

Submaximality is equivalent to
[local closedness of every subset](../theorems/submaximal-iff-locally-closed.md).
It implies both the [nodec condition](../theorems/submaximal-implies-nodec.md)
and the [separation axiom $T_{1/2}$](../theorems/submaximal-implies-t-half.md).
A [product of two non-discrete spaces](../theorems/submaximal-product-discrete-factor.md)
cannot be submaximal.
