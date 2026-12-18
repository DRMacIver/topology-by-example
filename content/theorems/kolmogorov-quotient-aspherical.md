---
name: The Kolmogorov quotient preserves and reflects asphericity
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: aspherical
status: lean
lean: TopologyByExample.KolmogorovQuotient.asphericalSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [aspherical](../properties/aspherical.md) if and only if $X$ is.

## Proof

The projection is a [homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md),
so it induces isomorphisms of all higher homotopy groups at every
basepoint. Every point of the quotient has a representative in $X$. $\blacksquare$
