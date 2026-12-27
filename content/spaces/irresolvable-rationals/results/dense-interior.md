---
name: Dense interiors of dense sets
status: lean
lean: TopologyByExample.IrresolvableRationals.dense_interior
order: 2
---
## Statement

Every dense set in the [irresolvable refinement of the rationals](../index.md)
has dense interior.

## Proof

The original topology on $\mathbb Q$ is Hausdorff and has a
clopen base of intervals with irrational endpoints. Every such
nonempty interval contains infinitely many rationals. The
[refinement theorem](../../../theorems/crowded-clopen-refinement.md)
therefore applies. $\blacksquare$
