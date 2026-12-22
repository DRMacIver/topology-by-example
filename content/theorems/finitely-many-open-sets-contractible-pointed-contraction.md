---
name: A basepoint for a contraction when there are finitely many open sets
kind: general
concerns:
  properties: [finitely-many-open-sets, contractible, pointed-contractions]
status: lean
lean: TopologyByExample.PointedContractions.exists_of_finite_opens
---
## Statement

A [contractible space](../properties/contractible.md) with
[finitely many open sets](../properties/finitely-many-open-sets.md)
admits a [pointed contraction](../properties/pointed-contractions.md)
at some point.

## Proof

The Kolmogorov quotient is
[finite](finitely-many-open-sets-finite-kolmogorov-quotient.md) and
[$T_0$](kolmogorov-quotient-t0.md). It is contractible since the
[quotient map is a homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md).
It therefore admits a
[contraction fixing some point](finite-t0-contractible-pointed-contraction.md).
Any representative of that point gives a
[basepoint for a contraction of the original space](pointed-contraction-kolmogorov-quotient.md).
$\blacksquare$
