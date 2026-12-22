---
name: Finitely generated fundamental groups and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.KolmogorovQuotient.finitelyGeneratedFundamentalGroupSpace_iff
---
## Statement

A space has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) does.

## Proof

The projection is a [homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md),
so each fundamental group maps isomorphically to the one at the image
point. A finite generating set transports along either the isomorphism
or its inverse. Every point downstairs has a representative upstairs.
$\blacksquare$
