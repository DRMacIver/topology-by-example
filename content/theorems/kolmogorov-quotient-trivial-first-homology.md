---
name: Vanishing first homology and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: trivial-first-homology
status: lean
lean: TopologyByExample.KolmogorovQuotient.trivialFirstHomologySpace_iff
---
## Statement

A space has [trivial first homology](../properties/trivial-first-homology.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) does.

## Proof

The quotient projection $X\to Q$ is a
[homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md).
It induces an isomorphism $H_1(X;\mathbb Z)\cong H_1(Q;\mathbb Z)$.
$\blacksquare$
