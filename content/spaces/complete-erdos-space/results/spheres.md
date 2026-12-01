---
name: Zero-dimensional metric spheres
status: lean
lean: TopologyByExample.CompleteErdos.sphere_zeroDimensional
---
## Statement

For every $c\in E_c$ and $r\in\mathbb R$, the sphere $\{x\in E_c:\|x-c\|_2=r\}$ is zero-dimensional.

## Proof

Map the sphere into $A^{\mathbb N}$ by its coordinates. This map is continuous and injective. Coordinate convergence on the sphere gives coordinate convergence after subtracting $c$, and the norms of these differences are constant. The [coordinate-and-norm convergence criterion](../../../theorems/l2-coordinate-norm-convergence.md) therefore recovers norm convergence. Thus the coordinate map induces the sphere's topology.

The countable real subspace $A$ is zero-dimensional: irrational endpoints give a clopen interval basis. Products and subspaces of zero-dimensional spaces are zero-dimensional. Hence the sphere is zero-dimensional. $\blacksquare$
