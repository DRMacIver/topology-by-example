---
name: 'Closed cubes in every finite dimension'
order: 19
status: lean
lean: TopologyByExample.WeakProduct.Switch.closed_cubes
---
## Statement

If $G$ is path connected then for each $n\in\mathbb N$ the
space $M(G,I,L)$ contains a closed copy of $[0,1]^n$.

## Proof

Join two distinct points of $G$ by a path. Since $G$ is Hausdorff,
the path [contains an arc](../../../theorems/hausdorff-path-contains-arc.md).
Use a copy of this arc independently in each of $n$ distinct
coordinates and retain the centre elsewhere. This gives a continuous
injection of the compact cube into the Hausdorff space $M(G,I,L)$,
hence a closed embedding. $\blacksquare$
