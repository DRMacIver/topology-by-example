---
name: First homology is not finitely generated
status: lean
lean: TopologyByExample.TwinRays.not_fg_first
order: 1
---
## Statement

For the [twin rays with common lower points](../index.md), the first
integral singular homology group is not finitely generated.

## Proof

For $n>0$, map each ray to a different upper point of the
[pseudocircle](../../pseudocircle/index.md), send $v_n$ to one lower
point and all other $v_j$ to the other. This map has a section sending
the lower points to $v_n,v_0$ and the upper points to $a_n,b_n$.
Both maps preserve order, hence are continuous. The induced map on
first homology is therefore onto
[$\mathbb Z$](../../pseudocircle/results/first-homology.md).

Every compact set meets only finitely many of the $v_j$, since each
principal upper set contains at most one of them. Thus for all large
$n$ the image of that compact set lies above one lower point. The
restriction to the compact set is
[homotopic to a constant](../../../theorems/pointwise-specialisation-homotopy.md).

A finite set of homology classes is represented by cycles supported
in a common compact set, the union of the images of their finitely
many singular simplices. Every sufficiently late map therefore
annihilates these classes. By surjectivity they cannot generate.
$\blacksquare$
