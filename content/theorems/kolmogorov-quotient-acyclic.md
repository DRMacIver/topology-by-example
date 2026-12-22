---
name: Integral acyclicity and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: acyclic
status: lean
lean: TopologyByExample.KolmogorovQuotient.acyclicSpace_iff
---
## Statement

A space is [acyclic](../properties/acyclic.md) if and only if its
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) is.

## Proof

The projection is a [homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md).
It identifies the path components and induces isomorphisms on integral
singular homology. Thus having precisely one path component and vanishing
homology in every positive degree is equivalent on the two sides.
$\blacksquare$
