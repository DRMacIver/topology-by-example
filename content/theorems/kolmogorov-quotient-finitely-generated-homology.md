---
name: Finite generation of total homology and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: finitely-generated-homology
status: lean
lean: TopologyByExample.KolmogorovQuotient.finitelyGeneratedHomologySpace_iff
---
## Statement

A space has [finitely generated total homology](../properties/finitely-generated-homology.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) does.

## Proof

The projection is a [homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md),
hence induces isomorphisms between corresponding integral homology
groups. These preserve finite generation in each degree and vanishing
above a common degree bound. $\blacksquare$
