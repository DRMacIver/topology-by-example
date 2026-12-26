---
name: 'The Kolmogorov quotient of a nodec space is nodec'
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.nodec, result.nodec]
status: lean
lean: TopologyByExample.NodecSpace.kolmogorov
---
## Statement

If $X$ is [nodec](../properties/nodec.md), so is its
[Kolmogorov quotient](../operators/kolmogorov-quotient.md).

## Proof

Choose one representative of each indistinguishability class. This
subspace is homeomorphic to the quotient, since every open set of $X$
is a union of classes. Apply [heredity](subspace-nodec.md). $\blacksquare$
