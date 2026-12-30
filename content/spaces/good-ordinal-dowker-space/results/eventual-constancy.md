---
name: Eventual constancy of continuous real functions
status: lean
lean: TopologyByExample.ChartOrdinal.eventually_constant
order: 20
---
## Statement

For every continuous $f:X\to\mathbb R$ there is a countable ordinal
$\alpha$ such that $f$ is constant on $[\alpha,\omega_1)$.

## Proof

Any two uncountable closed sets meet by
[Good’s construction](../../../theorems/good-ordinal-dowker.md).
Hence $f$ is [constant outside a countable set](../../../theorems/intersecting-closed-sets-real-functions.md).
Take $\alpha$ strictly above all the ordinals in that set. $\blacksquare$
