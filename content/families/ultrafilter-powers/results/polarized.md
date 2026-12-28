---
name: 'Failure of the polarized partition relation'
order: 4
status: lean
lean: TopologyByExample.Canjar.not_polarized
---
## Statement

No nonempty power of a free ultrafilter satisfies the
[polarized partition relation](../../../theorems/polarized-omega-covers.md)
for $\omega$-covers.

## Proof

Map each array to the set of positions of the ones on a fixed row.
All of $p$ occurs in the range, by taking constant arrays. Each
membership test is clopen. Thus the range is a
[free ultrafilter base obstructing splitting](../../../theorems/polarized-ultrafilter-base.md).
The polarized relation would give the required
[split](../../../theorems/polarized-omega-covers.md). $\blacksquare$
