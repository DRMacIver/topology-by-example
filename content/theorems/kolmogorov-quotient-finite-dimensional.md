---
name: Finite covering dimension and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: finite-dimensional
status: lean
lean: TopologyByExample.KolmogorovQuotient.finiteDimensional_iff
---
## Statement

A space is [finite-dimensional](../properties/finite-dimensional.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is.

## Proof

For each nonnegative integer $n$, the
[covering dimension bound](kolmogorov-quotient-covering-dimension.md)
$\dim X\le n$ passes both ways. Hence so does the existence of such a
bound. $\blacksquare$
