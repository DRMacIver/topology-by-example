---
name: The Kolmogorov quotient preserves and reflects the Alexandrov property
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: alexandrov
status: lean
lean: TopologyByExample.KolmogorovQuotient.alexandrovDiscrete_iff
---
## Statement

A space $X$ is [Alexandrov](../properties/alexandrov.md) if and only if its
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) is Alexandrov.

## Proof

Every open set of $X$ is a union of indistinguishability classes.
Thus inverse image under the quotient map gives a bijection from the
open sets of the quotient to those of $X$. Since inverse image commutes
with arbitrary intersections and detects openness by the quotient
topology, the two families are closed under arbitrary intersections
simultaneously. $\blacksquare$
