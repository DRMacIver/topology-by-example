---
name: The Kolmogorov quotient and local separability
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: locally-separable
status: lean
lean: TopologyByExample.KolmogorovQuotient.locallySeparableSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [locally separable](../properties/locally-separable.md) if and only if $X$ is.

## Proof

Let $q$ be the quotient map. For every open $U$ in $X$ we have
$q^{-1}(q(U))=U$ since indistinguishable points belong to the same
open sets. Thus $q(U)$ is open, so $q$ induces the topology of $X$.
The conclusion follows by
[invariance of local separability under inducing surjections](local-networks-inducing-surjections.md).
$\blacksquare$
