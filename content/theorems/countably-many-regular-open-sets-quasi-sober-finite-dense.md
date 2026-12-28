---
name: A finite dense set of generic points
kind: general
concerns:
  properties: [countably-many-regular-open-sets, quasi-sober]
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.finite_dense_of_quasiSober
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md) space with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
has a finite dense subset.

## Proof

Choose a generic point of each of the
[finitely many irreducible components](finite-regular-open-algebra.md).
Any nonempty open set meets some component and therefore contains
its generic point. $\blacksquare$
