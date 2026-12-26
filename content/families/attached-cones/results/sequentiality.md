---
name: Sequentiality and the original space
order: 7
status: lean
lean: TopologyByExample.AttachedCone.sequentialSpace_iff
---
## Statement

$A(X)$ is sequential if and only if $X$ is.

## Proof

*If $X$ is sequential.* Both [forming the cone](../../../theorems/uniform-cone-sequential.md)
and [attaching lines](../../../theorems/attached-lines-sequential.md)
preserve sequentiality.

*If $A(X)$ is sequential.* The same two theorems give sequentiality
first of the zero section $C_u(X)$ and then of $X$. $\blacksquare$
