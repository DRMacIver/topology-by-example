---
name: The Kolmogorov quotient and the local countable chain condition
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: locally-ccc
status: lean
lean: TopologyByExample.KolmogorovQuotient.locallyCCCSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [locally ccc](../properties/locally-ccc.md) if and only if $X$ is.

## Proof

Every open set of $X$ is a union of indistinguishability classes,
so it is the inverse image of an open set of the quotient. Thus the
quotient map is an inducing surjection, and the result follows by
[invariance of the local countable chain condition](local-networks-inducing-surjections.md).
$\blacksquare$
