---
name: Spaces with finitely many open sets have finitely generated fundamental groups
kind: implication
hypotheses: [finitely-many-open-sets]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.FiniteOpens.fgFundamentalGroup
---
## Statement

Every space with [finitely many open sets](../properties/finitely-many-open-sets.md)
has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

The [Kolmogorov quotient is finite](finitely-many-open-sets-finite-kolmogorov-quotient.md)
and hence has [finitely generated fundamental groups](finite-fundamental-group-generators.md).
The [homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md)
with the original space gives isomorphic fundamental groups at
corresponding points. $\blacksquare$
