---
name: Quasi-sobriety of coherent well-filtered hereditarily paracompact R₀ spaces
kind: implication
hypotheses: [r0, coherent, well-filtered, hereditarily-paracompact]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.KolmogorovQuotient.quasiSober_of_coherent_wellFiltered_hereditarilyParacompact
---
## Statement

Every [coherent](../properties/coherent.md)
[well-filtered](../properties/well-filtered.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$R_0$](../properties/r0.md) space is [quasi-sober](../properties/quasi-sober.md).

## Proof

Let $Y$ be the Kolmogorov quotient. It is
[$T_1$](kolmogorov-quotient-r0.md) and
[coherent](kolmogorov-quotient-coherent.md). Choosing one representative
from each class embeds $Y$ as a subspace, so it is hereditarily
paracompact. It is also well-filtered. Indeed, the inverse images of
compact saturated sets under the quotient map are compact and saturated.
Any open cover of an inverse image descends to an open cover of the given
set, since all open sets are unions of fibres. Pull back a filtered
family and the test open set to apply well-filteredness upstairs.

Thus $Y$ is [$k_2$-Hausdorff](t1-coherent-well-filtered-implies-k2-hausdorff.md)
and has [unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md).
Hereditary paracompactness now gives
[sobriety](hereditarily-paracompact-unique-sequential-limits-implies-sober.md).
[Quasi-sobriety passes back](kolmogorov-quotient-quasi-sober.md) to the space. $\blacksquare$
