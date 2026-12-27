---
name: 'Every based map from a positive-dimensional sphere contracts'
status: lean
lean: TopologyByExample.subsingleton_homotopyGroup_filledJuliaSet
order: 31
---
## Statement

For $c\in\mathbb C$, $x\in K_c$ and $n\ge1$, the group $\pi_n(K_c,x)$ is trivial.

## Proof

As in the [homology calculation](homology.md), $K_c$ fills all its
Jordan curves. Apply the [based contraction](../../../theorems/jordan-filling-homotopy.md).
More precisely, the filled hull of the sphere image is a contractible
subset of $K_c$ of the same diameter. Thus the contraction need never
leave this hull. $\blacksquare$
