---
name: 'No dense Čech-complete subspace'
order: 21
status: lean
lean: TopologyByExample.Canjar.no_dense_cech
---
## Statement

No dense subspace of $p^J$ is Čech-complete.

## Proof

Such a subspace would be dense in the ambient cube, hence a
[$G_\delta$ there](../../../theorems/cech-complete-dense-hausdorff.md).
A dense $G_\delta$ in the cube meets the disjoint copy obtained by
[reversing all bits](ambient-category.md), which is impossible. $\blacksquare$
