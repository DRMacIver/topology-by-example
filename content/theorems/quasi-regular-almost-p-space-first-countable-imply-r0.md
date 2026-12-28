---
name: Specialization in first countable quasi-regular almost P-spaces
kind: implication
hypotheses: [almost-p-space, quasi-regular, first-countable]
conclusion: r0
status: lean
lean: TopologyByExample.AlmostPSpace.r0_of_quasiRegular_firstCountable
---
## Statement

Every [first countable](../properties/first-countable.md)
[quasi-regular](../properties/quasi-regular.md)
[almost P-space](../properties/almost-p-space.md)
is [$R_0$](../properties/r0.md).

## Proof

Every singleton has
[saturation with nonempty interior](almost-p-space-first-countable-saturations.md).
Quasi-regularity then makes
[specialization symmetric](quasi-regular-saturations-imply-r0.md). $\blacksquare$
