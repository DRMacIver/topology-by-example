---
name: Dimension at most one and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: dim-at-most-one
status: lean
lean: TopologyByExample.KolmogorovQuotient.dimAtMostOneSpace_iff
---
## Statement

A space has [dimension at most one](../properties/dim-at-most-one.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) does.

## Proof

Apply [invariance of covering dimension](kolmogorov-quotient-covering-dimension.md)
with the bound $n=1$. $\blacksquare$
