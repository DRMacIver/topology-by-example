---
name: A perfectly normal Čech-complete space with a star covering obstruction
status: lean
lean: TopologyByExample.PrefixLayers.Example.positive
axioms: [martins-axiom-sigma-centred, ~ch]
order: 10
---
## Statement

Assume Martin’s axiom for $\sigma$-centred posets and the failure of
CH, in addition to the binary Souslin tree hypothesis. The space is
Čech complete, perfectly normal and weakly Lindelöf, but is not
strongly star-Lindelöf.

## Proof

The [clopen basis](../zero-dimensional.md) and the
[$T_1$ property](../t1.md) give Hausdorffness. Each point has a
[compact neighbourhood](../weakly-locally-compact.md), which gives
[Čech completeness](../../../theorems/weakly-locally-compact-t2-implies-cech-complete.md).
The space is [ultranormal](../ultranormal.md) under these assumptions
and [every closed set is a $G_\delta$](../gdelta-space.md).
This gives perfect normality. The
[countable chain condition](../countable-chain-condition.md) gives
[weak Lindelöfness](../../../theorems/countable-chain-condition-implies-weakly-lindelof.md).
The [tip cover](../strongly-star-lindelof.md) gives the negative
assertion. $\blacksquare$

Under CH the [Jones bound](../../../theorems/normal-ccc-countable-pi-character-small-extent.md)
rules out this combination in any space.
