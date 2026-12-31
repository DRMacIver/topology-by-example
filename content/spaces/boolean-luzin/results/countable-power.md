---
name: 'Every subspace of the countable power is Lindelöf'
order: 3
status: lean
lean: TopologyByExample.BooleanLuzin.example_countablePower
---
## Statement

The countable power of the [clopen refinement](../index.md) is
[hereditarily Lindelöf](../../../properties/hereditarily-lindelof.md).

## Proof

Every finite subproduct is
[hereditarily Rothberger](finite-powers.md). Each of its subspaces
is therefore Lindelöf by using the same open cover in each row.
Apply the [countable product theorem for hereditary Lindelöfness](../../../theorems/hereditarily-lindelof-countable-subproducts.md). $\blacksquare$
