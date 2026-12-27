---
name: 'The Kolmogorov quotient of a submaximal space is submaximal'
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.submaximal, result.submaximal]
status: lean
lean: TopologyByExample.SubmaximalSpace.kolmogorov
---
## Statement

If $X$ is [submaximal](../properties/submaximal.md), so is its
[Kolmogorov quotient](../operators/kolmogorov-quotient.md).

## Proof

Choose one representative of each indistinguishability class. This
subspace is homeomorphic to the quotient, since every open set of $X$
is a union of classes. Apply [heredity](subspace-submaximal.md). $\blacksquare$
