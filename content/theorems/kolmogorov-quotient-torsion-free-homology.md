---
name: The Kolmogorov quotient preserves and reflects torsion-free homology
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: torsion-free-homology
status: lean
lean: TopologyByExample.KolmogorovQuotient.torsionFreeHomologySpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$ has
[torsion-free integral homology](../properties/torsion-free-homology.md)
if and only if $X$ does.

## Proof

The projection is a [homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md).
It induces isomorphisms on integral singular homology in every degree. $\blacksquare$
