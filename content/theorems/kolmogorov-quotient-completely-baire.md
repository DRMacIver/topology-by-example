---
name: Complete Baireness and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: completely-baire
status: lean
lean: TopologyByExample.CompletelyBaire.quotient_iff
---
## Statement

A space is [completely Baire](../properties/completely-baire.md) if and only if its
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) is completely Baire.

## Proof

Every open set is saturated for topological indistinguishability,
so the quotient map [induces the original topology](completely-baire-inducing.md). $\blacksquare$
