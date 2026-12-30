---
name: Disjoint zero sets without a clopen separator
status: lean
lean: TopologyByExample.ProjectiveTree.endpoint_fibres
order: 30
---
## Statement

The sets $q^{-1}(0)$ and $q^{-1}(1)$ are disjoint zero sets, and no
clopen set contains the first and misses the second.

## Proof

They are zero sets of $q$ and $1-q$ viewed as real functions.
Each is nonempty since the [colour projection](open-colour.md)
is onto. The interval is connected, so [every nonempty clopen
set contains every colour](../../../theorems/souslin-colours-clopens.md).
In particular any clopen set containing the first fibre meets the
second. $\blacksquare$
