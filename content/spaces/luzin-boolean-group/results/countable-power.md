---
name: The countable power is hereditarily Lindelöf
status: lean
lean: TopologyByExample.LuzinBoolean.hereditarilyLindelof_countablePower
order: 8
---
## Statement

The power $G^{\mathbb N}$ is
[hereditarily Lindelöf](../../../properties/hereditarily-lindelof.md).

## Proof

Every subspace of every finite power is
[Rothberger](rothberger-powers.md), hence Lindelöf by repeating a
single cover. Apply the
[countable product theorem](../../../theorems/hereditarily-lindelof-countable-subproducts.md).
$\blacksquare$
