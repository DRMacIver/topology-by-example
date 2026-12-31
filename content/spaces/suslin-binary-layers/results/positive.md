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

Under [CH](../../../axioms/ch.md) no space has this combination. Let $X$ be
Čech complete, perfectly normal and weakly Lindelöf. It is
[completely Baire](../../../theorems/cech-complete-implies-completely-baire.md),
so it satisfies the
[countable chain condition](../../../theorems/weakly-lindelof-baire-gdelta-imply-ccc.md),
and it is [first countable](../../../theorems/cech-complete-perfectly-normal-implies-first-countable.md).
Hence it has [no closed discrete set of size continuum](../../../theorems/ccc-pi-character-normal-extent.md).
Under CH this gives
[countable extent](../../../theorems/ch-uncountable-extent-implies-closed-discrete-continuum.md),
and therefore
[strong star-Lindelöfness](../../../theorems/t1-countable-extent-imply-strongly-star-lindelof.md).
