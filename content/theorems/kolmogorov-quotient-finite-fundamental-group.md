---
name: Finite fundamental groups and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: finite-fundamental-group
status: lean
lean: TopologyByExample.KolmogorovQuotient.finiteFundamentalGroupSpace_iff
---
## Statement

A space has [finite fundamental groups](../properties/finite-fundamental-group.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) does.

## Proof

The quotient map is a surjective
[homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md).
Every fundamental group of the original space is isomorphic to the
one based at the image point, and all basepoints of the quotient occur.
Thus finiteness passes both ways. $\blacksquare$
