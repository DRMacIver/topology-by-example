---
name: Vanishing Euler characteristic and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: euler-characteristic-zero
status: lean
lean: TopologyByExample.KolmogorovQuotient.eulerCharacteristicZeroSpace_iff
---
## Statement

A space has [vanishing Euler characteristic](../properties/euler-characteristic-zero.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) does.

## Proof

The quotient projection induces isomorphisms on rational homology
because it is a [homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md).
The two spaces therefore satisfy the same finiteness conditions on
rational homology and, when these hold, have identical alternating
sums of Betti numbers. $\blacksquare$
