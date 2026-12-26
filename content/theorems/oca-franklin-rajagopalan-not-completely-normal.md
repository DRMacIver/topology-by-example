---
name: 'Under $\mathsf{OCA}$, the Franklin–Rajagopalan space fails complete normality'
kind: general
status: lean
axioms: [oca]
lean: TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_oca
concerns:
  properties: [completely-normal]
  spaces: [franklin-rajagopalan-space, franklin-rajagopalan-initial]
---
## Statement

Under the [Open Coloring Axiom](../axioms/oca.md), the
[Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-space/index.md)
is not [completely normal](../properties/completely-normal.md).

## Proof

[Complete normality passes to subspaces](subspace-completely-normal.md).
In particular it would pass to the subspace consisting of the natural
numbers and all countable indices. Under the axiom this
[initial part fails complete normality](oca-franklin-rajagopalan-initial-not-completely-normal.md).
$\blacksquare$
