---
name: 'Every countable group acts fixing any finite set'
status: lean
lean: TopologyByExample.exists_injective_action_fixing_finite_cantor
order: 5
---
## Statement

For any finite subset $S$ of the Cantor set, every countable group
acts faithfully by homeomorphisms fixing $S$ pointwise.

## Proof

The Cantor set is compact, metrizable and totally disconnected
and has no isolated points. Apply the [open patch theorem](../../../theorems/cantor-patch-actions.md)
with the whole Cantor set as the open patch. $\blacksquare$
