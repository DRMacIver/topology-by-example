---
name: The strong Choquet game in quasi-sober spaces of finite cellularity
kind: implication
hypotheses: [countably-many-regular-open-sets, quasi-sober]
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.stronglyChoquet_of_quasiSober
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md) space with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
is [strongly Choquet](../properties/strongly-choquet.md).

## Proof

The space has a
[finite dense set of generic points](countably-many-regular-open-sets-quasi-sober-finite-dense.md),
which gives a [winning strategy](finite-dense-implies-strongly-choquet.md).
$\blacksquare$
