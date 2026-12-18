---
name: The Kolmogorov quotient preserves and reflects torsion-freeness of fundamental groups
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.KolmogorovQuotient.torsionFreeFundamentalGroupSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
has a [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md) if and only if $X$ does.

## Proof

The projection is a [homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md),
so it induces isomorphisms of fundamental groups at every
basepoint. Every point of the quotient has a representative in $X$. $\blacksquare$
