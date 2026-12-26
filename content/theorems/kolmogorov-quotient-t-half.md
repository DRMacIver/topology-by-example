---
name: 'The Kolmogorov quotient of a $T_{1/2}$ space is $T_{1/2}$'
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.t-half, result.t-half]
status: lean
lean: TopologyByExample.THalfSpace.kolmogorov
---
## Statement

If $X$ is [$T_{1/2}$](../properties/t-half.md), so is its
[Kolmogorov quotient](../operators/kolmogorov-quotient.md).

## Proof

Choose one representative of each indistinguishability class. This
subspace is homeomorphic to the quotient, since every open set of $X$
is a union of classes. Apply [heredity](subspace-t-half.md). $\blacksquare$
