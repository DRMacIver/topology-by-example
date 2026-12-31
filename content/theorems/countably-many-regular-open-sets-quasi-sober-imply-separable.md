---
name: Separability from finitely many generic points
kind: implication
hypotheses: [countably-many-regular-open-sets, quasi-sober]
conclusion: separable
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.separable_of_quasiSober
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md) space with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
is [separable](../properties/separable.md).

## Proof

Choosing one generic point from each irreducible component gives a
[finite dense set](countably-many-regular-open-sets-quasi-sober-finite-dense.md),
which in particular is countable. $\blacksquare$
