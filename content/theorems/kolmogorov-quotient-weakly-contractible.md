---
name: Weak contractibility and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: weakly-contractible
status: lean
lean: TopologyByExample.KolmogorovQuotient.weakContractible_iff
---
## Statement

A space is [weakly contractible](../properties/weakly-contractible.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is.

## Proof

The projection and a section are
[homotopy inverses](kolmogorov-quotient-homotopy-equivalence.md).
In particular, either both spaces are nonempty or neither is.
If one is weakly contractible, take any sphere map into the other.
Compose it with the map into the weakly contractible space, contract
the composite and map back. This contracts a map homotopic to the
original sphere map. $\blacksquare$
