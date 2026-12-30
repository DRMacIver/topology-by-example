---
name: Nonsingleton strong deformation retracts are the sets meeting continuum many rows
order: 2
status: lean
lean: TopologyByExample.FiniteRows.retraction
---
## Statement

A subset with at least two points is a
[strong deformation retract](../../../glossary/homotopy-and-retract.md)
exactly when it meets continuum many rows.

## Proof

The [retract criterion](../../../theorems/finite-row-retracts.md)
says that a retraction exists precisely under this cardinality
condition. Given any such retraction, view it as a map from $X$ to
itself. It fixes the subspace pointwise. The
[relative homotopy](../../../theorems/finite-row-relative.md)
deforms the identity to this map while keeping the subspace fixed. $\blacksquare$
