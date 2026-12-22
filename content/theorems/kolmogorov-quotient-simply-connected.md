---
name: Simple connectivity and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: simply-connected
status: lean
lean: TopologyByExample.KolmogorovQuotient.simplyConnectedSpace_iff
---
## Statement

A space is [simply connected](../properties/simply-connected.md) if and
only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is.

## Proof

The quotient map is a [homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md).
It gives a bijection of path components and isomorphisms of all
fundamental groups at corresponding points. Thus the conditions of
having exactly one path component and having trivial fundamental
groups pass in both directions. $\blacksquare$
