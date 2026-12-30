---
name: 'The category ideal is unchanged'
order: 20
status: lean
lean: TopologyByExample.RigidTraces.meagre_tests
---
## Statement

For $A\subseteq X$ the following are equivalent.

* $A$ is meagre in $X$.
* $\pi[A]$ is meagre in ordinary Baire space.
* $A$ is [σ-closed-discrete](../../../properties/sigma-closed-discrete.md).
* $A$ is [σ-discrete](../../../properties/sigma-discrete.md).

## Proof

The [nowhere dense sets coincide](../../../theorems/nodec-branch-traces.md)
in the two topologies, so their countable unions coincide too.
The [discrete cover criterion](../../../theorems/nodec-meagre-subspaces.md)
applies since $X$ is a crowded Hausdorff nodec space. $\blacksquare$
